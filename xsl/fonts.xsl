<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

  <!-- add some styles to the ones docbook provides.  It's probably
  bad form to rely on the face attribute, since it's an html
  extension. -->
  
  <xsl:template name="inline.sansserifseq">
    <xsl:param name="content">
      <xsl:if test="@id">
        <a name="{@id}"/>
      </xsl:if>
      <xsl:apply-templates/>
    </xsl:param>
    <font face="helvetica"><xsl:copy-of select="$content"/></font>
  </xsl:template>

  <xsl:template name="inline.boldsansserifseq">
    <xsl:param name="content">
      <xsl:if test="@id">
        <a name="{@id}"/>
      </xsl:if>
      <xsl:apply-templates/>
    </xsl:param>
    <b><font face="helvetica"><xsl:copy-of select="$content"/></font></b>
  </xsl:template>

  <!-- change the font choices for some elements -->
  <xsl:template match="application">
    <xsl:call-template name="inline.boldsansserifseq"/>
  </xsl:template>

  <xsl:template match="guimenuitem">
    <xsl:call-template name="inline.boldsansserifseq"/>
  </xsl:template>

  <xsl:template match="guimenu">
    <xsl:call-template name="inline.sansserifseq"/>
  </xsl:template>

  <!-- 
       Change the typography for xrefs to various things.  For each
       target, an xref-to template must be provided.
       If the target has an xreflabel attribute, then 
       xreflabel template must be modified.

       TODO: Add role to all <refentry>s.
       TODO: Change <link>s to <xref>s where possible.
       TODO: Links to specific Fields, Fluxes, and equations aren't handled.

       TODO: Merge this into oofhtml.xsl.  It's not entirely specific
       to fonts anymore.
  -->

  <!-- Setting verbose==1 in these templates ensures that a warning
       message is printed for missing links. -->
  
  <xsl:template match="refentry[@role='OOFClass']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="1"/>
    <code class="classname"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry//anchor[role='OOFClass']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="1"/>
    <code class="classname"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry[@role='OOFFunction']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="1"/>
    <code class="function"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry[@role='Registration']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="1"/>
    <code class="classname"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry[@role='RegisteredClass']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="1"/>
    <code class="classname"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry[@role='Enum']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="1"/>
    <code class="classname"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry[@role='MenuItem']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="1"/>
    <b><xsl:apply-imports/></b>
  </xsl:template>
  
  <xsl:template match="refentry[@role='Menu']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="1"/>
    <b><xsl:apply-imports/></b>
  </xsl:template>

  <!-- Parameter classes documented in refParameter.xml are in
       refsections, not refentrys.  -->
  <xsl:template match="refsection[@role='OOFParameter']"
                mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="1"/>
    <xsl:choose>
      <!-- Use explicit xreflabel if one is manually set on the element -->
      <xsl:when test="@xreflabel">
        <code class="classname">
          <xsl:value-of select="@xreflabel"/>
        </code>
      </xsl:when>
      <!-- Otherwise, extract the part of @id after the prefix -->
      <xsl:when test="contains(@id, 'Class-')">
        <code class="classname">
          <xsl:value-of select="substring-after(@id, 'Class-')"/>
        </code>
      </xsl:when>
      <!-- Fallback to standard DocBook xref generation -->
      <xsl:otherwise>
        <xsl:apply-imports/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
  <!-- xref.xreflabel is used to extract an object's xreflabel
       attribute, if it has one.  This is not specific to refentry
       tags.
       TODO: If the xref-to templates above all check for the presence
       of xreflabel, can we skip this xref.xreflabel template?
  -->
  <xsl:template name="xref.xreflabel">
    <xsl:param name="target" select="."/>
    <xsl:choose>
      <xsl:when test="$target/@role='OOFClass'">
        <xsl:comment>XREFLABEL</xsl:comment>
        <code class="classname"><xsl:value-of select="$target/@xreflabel"/></code>
      </xsl:when>
      <xsl:when test="$target/@role='Registration'">
        <code class="classname"><xsl:value-of select="$target/@xreflabel"/></code>      
      </xsl:when>
      <xsl:when test="$target/@role='RegisteredClass'">
        <code class="classname"><xsl:value-of select="$target/@xreflabel"/></code>      
      </xsl:when>
      <xsl:when test="$target/@role='OOFFunction'">
        <code class="function"><xsl:value-of select="$target/@xreflabel"/></code>
      </xsl:when>
      <xsl:when test="$target/@role='Enum'">
        <code class="classname"><xsl:value-of select="$target/@xreflabel"/></code>
      </xsl:when>
      <xsl:when test="$target/@role='MenuItem'">
        <b><xsl:value-of select="$target/@xreflabel"/></b>      
      </xsl:when>
      <xsl:when test="$target/@role='Menu'">
        <b><xsl:value-of select="$target/@xreflabel"/></b>      
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$target/@xreflabel"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

</xsl:stylesheet>
