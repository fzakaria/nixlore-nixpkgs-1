From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkgmap{,-splitter}: make deterministic add missing phase hook calls
Date: Sun, 10 Mar 2024 14:27:07 +0000
Message-ID: <294708.c1987251078@nixpkgs.nixlore.dev>
In-Reply-To: <294708@nixpkgs.nixlore.dev>
References: <294708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294708#issuecomment-1987251078
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```xml
<h2>Failures</h2>
<table class="details" border="0" cellpadding="5" cellspacing="2" width="95%">
<tr valign="top">
<th>Name</th><th>Status</th><th width="80%">Type</th><th nowrap>Time(s)</th>
</tr>
<tr valign="top" class="Failure">
<td><a name="testJavaRules"></a>testJavaRules</td><td>Failure</td><td>expected:&lt;0&gt; but was:&lt;1&gt;
<br>
<br>
<code>junit.framework.AssertionFailedError: expected:&lt;0&gt; but was:&lt;1&gt;
<br>
at uk.me.parabola.imgfmt.app.srt.SrtCollatorTest.testJavaRules(SrtCollatorTest.java:128)
<br>
at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
<br>
</code></td><td>0.031</td>
</tr>
</table>
<div class="Properties">
<a href="javascript:displayProperties('uk.me.parabola.imgfmt.app.srt.SrtCollatorTest');">
Properties &raquo;
</a>
</div>
```
