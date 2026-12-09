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
  -->
  
  <xsl:template match="refentry[@role='OOFClass']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="0"/>
    <code class="classname"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry[@role='OOFFunction']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="0"/>
    <code class="function"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry[@role='Registration']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="0"/>
    <code class="classname"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry[@role='RegisteredClass']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="0"/>
    <code class="classname"><xsl:apply-imports/></code>
  </xsl:template>

  <xsl:template match="refentry[@role='MenuItem']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="0"/>
    <b><xsl:apply-imports/></b>
  </xsl:template>
  
  <xsl:template match="refentry[@role='Menu']" mode="xref-to">
    <xsl:param name="referrer"/>
    <xsl:param name="xrefstyle"/>
    <xsl:param name="verbose" select="0"/>
    <b><xsl:apply-imports/></b>
  </xsl:template>
  
  <!-- xref.xreflabel is used to extract an object's xreflabel
       attribute, if it has one.  -->
  <xsl:template name="xref.xreflabel">
    <xsl:param name="target" select="."/>
    <xsl:choose>
      <xsl:when test="$target/@role='OOFClass'">
        <code class="classname"><xsl:value-of select="$target/@xreflabel"/></code>
      </xsl:when>
      <xsl:when test="$target/@role='Registration'">
        <code class="classname"><xsl:value-of select="$target/@xreflabel"/></code>      
      </xsl:when>
      <xsl:when test="$target/@role='RegisteredClass'">
        <code class="classname"><xsl:value-of select="$target/@xreflabel"/></code>      
      </xsl:when>
      <xsl:when test="$target/@role='OOFFunction'">
        <code class="functionXX"><xsl:value-of select="$target/@xreflabel"/></code>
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
