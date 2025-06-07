From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_8: 8.14.1 -> 8.14.2
Date: Sat, 07 Jun 2025 18:48:10 +0000
Message-ID: <414701.c2952870903@nixpkgs.nixlore.dev>
In-Reply-To: <414701@nixpkgs.nixlore.dev>
References: <414701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414701#issuecomment-2952870903
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414701`
Commit: `62b549a605714039b1f08c135d290c3bd3752ee5`

---
### `x86_64-linux`

  :white_check_mark: 82 packages built:

- alda
- animeko
- apkeditor
- apkleaks
- apkleaks.dist
- apksigcopier
- apksigcopier.dist
- apksigner
- armitage
- atlauncher
- bandcamp-collection-downloader
- bisq2
- cie-middleware-linux
- coulomb
- crossfire-gridarta
- crossfire-jxclient
- cryptomator
- diffoscope
- diffoscope.dist
- diffoscope.man
- ed-odyssey-materials-helper
- experienced-pixel-dungeon
- fdroidserver
- fdroidserver.dist
- freenet
- freeplane
- freerouting
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm
- gotenberg
- gpx-animator
- gradle (gradle_8)
- gradle-unwrapped
- gscan2pdf
- gscan2pdf.man
- jabref
- jadx
- java-hamcrest
- javaPackages.openjfx23
- jextract
- jextract-21
- json2cdn
- key
- keyboard-layout-editor
- keyguard
- kotlin-language-server
- libeufin
- mindustry
- mindustry-server
- mindustry-wayland
- moneydance
- mucommander
- nextflow
- nf-test
- openjfx24
- pdfchain
- pdftk
- pdftowrite
- pdftowrite.dist
- pkl
- quake-injector
- rat-king-adventure
- rkpd2
- shattered-pixel-dungeon
- shorter-pixel-dungeon
- signaturepdf
- slimevr
- slimevr-server
- sparrow
- stirling-pdf
- summoning-pixel-dungeon
- tower-pixel-dungeon
- velocity

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- slimevr

  :x: 52 packages failed to build:

- alda
- apkeditor
- apkleaks
- apkleaks.dist
- apksigcopier
- apksigcopier.dist
- apksigner
- armitage
- bandcamp-collection-downloader
- diffoscope
- diffoscope.dist
- diffoscope.man
- experienced-pixel-dungeon
- fdroidserver
- fdroidserver.dist
- freerouting
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm
- gpx-animator
- jadx
- java-hamcrest
- jextract
- json2cdn
- key
- keyboard-layout-editor
- libeufin
- mindustry-server
- mucommander
- nextflow
- nf-test
- pdfchain
- pdftk
- pkl
- quake-injector
- rat-king-adventure
- rkpd2
- shattered-pixel-dungeon
- shorter-pixel-dungeon
- signaturepdf
- slimevr-server
- stirling-pdf
- summoning-pixel-dungeon
- tower-pixel-dungeon

  :white_check_mark: 4 packages built:

- gradle (gradle_8)
- gradle-unwrapped
- jextract-21
- kotlin-language-server

---

Error logs: `aarch64-darwin`

apksigner
<pre>      > Could not resolve software.amazon.awssdk:url-connection-client:2.24.7.
         > Could not get resource 'https://dl.google.com/dl/android/maven2/software/amazon/awssdk/url-connection-client/2.24.7/url-connection-client-2.24.7.pom'.
            > Could not GET 'https://dl.google.com/dl/android/maven2/software/amazon/awssdk/url-connection-client/2.24.7/url-connection-client-2.24.7.pom'.
               > Got SSL handshake exception during request. It might be caused by SSL misconfiguration
                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 16s
1 actionable task: 1 executed</pre>

armitage
<pre>         project :armitage
      > Could not resolve org.msgpack:msgpack:0.6.12.
         > Could not get resource 'https://repo.maven.apache.org/maven2/org/msgpack/msgpack/0.6.12/msgpack-0.6.12.pom'.
            > Could not GET 'https://repo.maven.apache.org/maven2/org/msgpack/msgpack/0.6.12/msgpack-0.6.12.pom'.
               > Got SSL handshake exception during request. It might be caused by SSL misconfiguration
                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 5s</pre>

bandcamp-collection-downloader
<pre>
* Where:
Build file '/private/tmp/nix-build-bandcamp-collection-downloader-0-unstable-2024-10-29.drv-0/source/build.gradle.kts' line: 1

* What went wrong:
Plugin [id: 'org.jetbrains.kotlin.jvm', version: '2.0.21'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.jetbrains.kotlin.jvm:org.jetbrains.kotlin.jvm.gradle.plugin:2.0.21')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 32s</pre>

experienced-pixel-dungeon
<pre>                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target
      > Could not resolve org.json:json:20170516.
         > Could not get resource 'https://oss.sonatype.org/content/repositories/snapshots/org/json/json/20170516/json-20170516.pom'.
            > Could not GET 'https://oss.sonatype.org/content/repositories/snapshots/org/json/json/20170516/json-20170516.pom'.
               > Got SSL handshake exception during request. It might be caused by SSL misconfiguration
                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 24s</pre>

freerouting
<pre>
* Where:
Build file '/private/tmp/nix-build-freerouting-2.1.0.drv-0/source/build.gradle' line: 8

* What went wrong:
Plugin [id: 'com.vanniktech.maven.publish', version: '0.31.0'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'com.vanniktech.maven.publish:com.vanniktech.maven.publish.gradle.plugin:0.31.0')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 15s</pre>

ghidra
<pre>FAILURE: Build failed with an exception.

* What went wrong:
Could not resolve all artifacts for configuration 'classpath'.
> Could not resolve commons-io:commons-io:2.11.0.
  Required by:
      unspecified:unspecified:unspecified
   > Could not resolve commons-io:commons-io:2.11.0.
      > Could not get resource 'https://repo.maven.apache.org/maven2/commons-io/commons-io/2.11.0/commons-io-2.11.0.pom'.
         > Could not GET 'https://repo.maven.apache.org/maven2/commons-io/commons-io/2.11.0/commons-io-2.11.0.pom'.
            > Got SSL handshake exception during request. It might be caused by SSL misconfiguration
               > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 4s</pre>

gpx-animator
<pre>
* Where:
Build file '/private/tmp/nix-build-gpx-animator-1.8.2.drv-0/source/build.gradle' line: 19

* What went wrong:
Plugin [id: 'com.github.johnrengelman.shadow', version: '8.1.1'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'com.github.johnrengelman.shadow:com.github.johnrengelman.shadow.gradle.plugin:8.1.1')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 9s</pre>

jadx
<pre>
* Where:
Build file '/private/tmp/nix-build-jadx-1.5.0.drv-0/source/buildSrc/build.gradle.kts' line: 1

* What went wrong:
Plugin [id: 'org.gradle.kotlin.kotlin-dsl', version: '5.2.0'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.gradle.kotlin.kotlin-dsl:org.gradle.kotlin.kotlin-dsl.gradle.plugin:5.2.0')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 13s</pre>

java-hamcrest
<pre>
- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'biz.aQute.bnd.builder:biz.aQute.bnd.builder.gradle.plugin:6.4.0')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 20s</pre>

jextract
<pre>> Task :classes
> Task :jar

> Task :createJextractJmod FAILED
Fehler: Pfad nicht gefunden: /private/tmp/nix-build-jextract-unstable-2025-05-08.drv-0/source/build/jmod_inputs/libs

FAILURE: Build failed with an exception.

* What went wrong:
Execution failed for task ':createJextractJmod'.
> Process 'command '/nix/store/y062kq62yqkjl93yb4w8prj7gy2vf7kq-zulu-ca-jdk-23.0.0/bin/jmod'' finished with non-zero exit value 2

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 9s
5 actionable tasks: 5 executed</pre>

json2cdn
<pre>
* Where:
Build file '/private/tmp/nix-build-json2cdn-0.1.0.drv-0/source/build.gradle.kts' line: 1

* What went wrong:
Plugin [id: 'com.gradleup.shadow', version: '8.3.5'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'com.gradleup.shadow:com.gradleup.shadow.gradle.plugin:8.3.5')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 37s</pre>

key
<pre>
* Where:
Build file '/private/tmp/nix-build-key-2.12.3.drv-0/source/build.gradle' line: 15

* What went wrong:
Plugin [id: 'com.github.hierynomus.license-base', version: '0.16.1'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'com.github.hierynomus.license-base:com.github.hierynomus.license-base.gradle.plugin:0.16.1')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 7s</pre>

keyboard-layout-editor
<pre>
- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.openjfx.javafxplugin:org.openjfx.javafxplugin.gradle.plugin:0.1.0')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 4s</pre>

libeufin
<pre>
* Where:
Build file '/private/tmp/nix-build-libeufin-1.0.2.drv-0/libeufin/build.gradle' line: 4

* What went wrong:
Plugin [id: 'org.jetbrains.kotlin.jvm', version: '2.1.20'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.jetbrains.kotlin.jvm:org.jetbrains.kotlin.jvm.gradle.plugin:2.1.20')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 15s</pre>

mindustry-server
<pre>      > Could not resolve com.github.libgdx.gdx-jnigen:gdx-jnigen-gradle:dffc32eecbf77aad264991ea44f1767a58cbee9d.
         > Could not get resource 'https://dl.google.com/dl/android/maven2/com/github/libgdx/gdx-jnigen/gdx-jnigen-gradle/dffc32eecbf77aad264991ea44f1767a58cbee9d/gdx-jnigen-gradle-dffc32eecbf77aad264991ea44f1767a58cbee9d.pom'.
            > org.apache.http.ssl.SSLInitializationException: Keystore was tampered with, or password was incorrect
      > Could not resolve com.github.libgdx.gdx-jnigen:gdx-jnigen-gradle:dffc32eecbf77aad264991ea44f1767a58cbee9d.
         > Could not get resource 'https://jitpack.io/com/github/libgdx/gdx-jnigen/gdx-jnigen-gradle/dffc32eecbf77aad264991ea44f1767a58cbee9d/gdx-jnigen-gradle-dffc32eecbf77aad264991ea44f1767a58cbee9d.pom'.
            > org.apache.http.ssl.SSLInitializationException: Keystore was tampered with, or password was incorrect

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 7s</pre>

mucommander
<pre>
* Where:
Build file '/private/tmp/nix-build-mucommander-1.5.2-1.drv-0/source/build.gradle' line: 12

* What went wrong:
Plugin [id: 'com.athaydes.osgi-run', version: '1.6.0'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'com.athaydes.osgi-run:com.athaydes.osgi-run.gradle.plugin:1.6.0')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 17s</pre>

nextflow
<pre>
* Where:
Settings file '/private/tmp/nix-build-nextflow-24.08.0-edge.drv-0/source/settings.gradle' line: 21

* What went wrong:
Plugin [id: 'org.gradle.toolchains.foojay-resolver-convention', version: '0.7.0'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.gradle.toolchains.foojay-resolver-convention:org.gradle.toolchains.foojay-resolver-convention.gradle.plugin:0.7.0')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 4s</pre>

pdftk
<pre>
* Where:
Build file '/private/tmp/nix-build-pdftk-3.3.3.drv-0/source/build.gradle' line: 4

* What went wrong:
Plugin [id: 'com.diffplug.spotless', version: '6.10.0'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'com.diffplug.spotless:com.diffplug.spotless.gradle.plugin:6.10.0')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 9s</pre>

pkl
<pre>* Where:
Settings file '/private/tmp/nix-build-pkl-0.28.2.drv-0/source/settings.gradle.kts' line: 59

* What went wrong:
Plugin [id: 'org.gradle.toolchains.foojay-resolver-convention', version: '0.8.0'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'org.gradle.toolchains.foojay-resolver-convention:org.gradle.toolchains.foojay-resolver-convention.gradle.plugin:0.8.0')
  Searched in the following repositories:
    MavenRepo
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 12s</pre>

quake-injector
<pre>]

Diesem Zertifikat vertrauen? [Nein]:  Falsche Antwort. Wiederholen Sie den Vorgang
Diesem Zertifikat vertrauen? [Nein]:  Zertifikat wurde nicht zu Keystore hinzugefügt
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

Welcome to Gradle 8.14.2!

Here are the highlights of this release:
 - Java 24 support
 - GraalVM Native Image toolchain selection
 - Enhancements to test reporting
 - Build Authoring improvements

For more details see https://docs.gradle.org/8.14.2/release-notes.html

To honour the JVM settings for this build a single-use Daemon process will be forked. For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/gradle_daemon.html#sec:disabling_the_daemon in the Gradle documentation.
Daemon will be stopped at the end of the build </pre>

rat-king-adventure
<pre>                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target
      > Could not resolve org.json:json:20170516.
         > Could not get resource 'https://oss.sonatype.org/content/repositories/snapshots/org/json/json/20170516/json-20170516.pom'.
            > Could not GET 'https://oss.sonatype.org/content/repositories/snapshots/org/json/json/20170516/json-20170516.pom'.
               > Got SSL handshake exception during request. It might be caused by SSL misconfiguration
                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 23s</pre>

shorter-pixel-dungeon
<pre>                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target
      > Could not resolve org.json:json:20170516.
         > Could not get resource 'https://oss.sonatype.org/content/repositories/snapshots/org/json/json/20170516/json-20170516.pom'.
            > Could not GET 'https://oss.sonatype.org/content/repositories/snapshots/org/json/json/20170516/json-20170516.pom'.
               > Got SSL handshake exception during request. It might be caused by SSL misconfiguration
                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 20s</pre>

slimevr-server
<pre>Build file '/private/tmp/nix-build-slimevr-server-0.15.0.drv-0/source/server/build.gradle.kts' line: 1

* What went wrong:
Plugin [id: 'com.diffplug.spotless', version: '7.0.2'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Included Builds (No included builds contain this plugin)
- Plugin Repositories (could not resolve plugin artifact 'com.diffplug.spotless:com.diffplug.spotless.gradle.plugin:7.0.2')
  Searched in the following repositories:
    Gradle Central Plugin Repository
    Google
    MavenRepo

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

BUILD FAILED in 15s</pre>

summoning-pixel-dungeon
<pre>                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target
      > Could not resolve org.json:json:20170516.
         > Could not get resource 'https://repo.maven.apache.org/maven2/org/json/json/20170516/json-20170516.pom'.
            > Could not GET 'https://repo.maven.apache.org/maven2/org/json/json/20170516/json-20170516.pom'.
               > Got SSL handshake exception during request. It might be caused by SSL misconfiguration
                  > PKIX path building failed: sun.security.provider.certpath.SunCertPathBuilderException: unable to find valid certification path to requested target

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.2/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 12s</pre>
