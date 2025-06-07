From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_7: 7.6.4 -> 7.6.5
Date: Sat, 07 Jun 2025 13:48:01 +0000
Message-ID: <414705.c2952506843@nixpkgs.nixlore.dev>
In-Reply-To: <414705@nixpkgs.nixlore.dev>
References: <414705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414705#issuecomment-2952506843
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414705`
Commit: `29cac6e933047bcb2313f64fd224372b8ab75fcd`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- scenic-view

  :x: 6 packages failed to build:

- corretto11
- corretto17
- corretto21
- fastddsgen
- keyspersecond
- marytts

  :white_check_mark: 2 packages built:

- gradle_7
- gradle_7-unwrapped

---

Error logs: `aarch64-darwin`

corretto11
<pre>
* What went wrong:
Execution failed for task ':installers:mac:tar:configureBuild'.
> Process 'command 'bash'' finished with non-zero exit value 1

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

Deprecated Gradle features were used in this build, making it incompatible with Gradle 8.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

See https://docs.gradle.org/7.6.5/userguide/command_line_interface.html#sec:command_line_warnings

BUILD FAILED in 7m 15s
8 actionable tasks: 8 executed</pre>

corretto17
<pre>
* What went wrong:
Execution failed for task ':installers:mac:tar:configureBuild'.
> Process 'command 'bash'' finished with non-zero exit value 1

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

Deprecated Gradle features were used in this build, making it incompatible with Gradle 8.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

See https://docs.gradle.org/7.6.5/userguide/command_line_interface.html#sec:command_line_warnings

BUILD FAILED in 6m 19s
8 actionable tasks: 8 executed</pre>

corretto21
<pre>
* What went wrong:
Execution failed for task ':installers:mac:tar:configureBuild'.
> Process 'command 'bash'' finished with non-zero exit value 1

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

Deprecated Gradle features were used in this build, making it incompatible with Gradle 8.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

See https://docs.gradle.org/7.6.5/userguide/command_line_interface.html#sec:command_line_warnings

BUILD FAILED in 6m 42s
8 actionable tasks: 8 executed</pre>

fastddsgen
<pre>         project :idl-parser
      > Could not resolve org.antlr:antlr4:4.13.0.
         > Could not get resource 'https://repo.maven.apache.org/maven2/org/antlr/antlr4/4.13.0/antlr4-4.13.0.pom'.
            > java.security.NoSuchAlgorithmException: Error constructing implementation (algorithm: Default, provider: SunJSSE, class: sun.security.ssl.SSLContextImpl$DefaultSSLContext)
   > Could not resolve org.openjdk.nashorn:nashorn-core:15.4.
     Required by:
         project :idl-parser
      > Could not resolve org.openjdk.nashorn:nashorn-core:15.4.
         > Could not get resource 'https://repo.maven.apache.org/maven2/org/openjdk/nashorn/nashorn-core/15.4/nashorn-core-15.4.pom'.
            > java.security.NoSuchAlgorithmException: Error constructing implementation (algorithm: Default, provider: SunJSSE, class: sun.security.ssl.SSLContextImpl$DefaultSSLContext)

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 9s
1 actionable task: 1 executed</pre>

keyspersecond
<pre>* Where:
Build file '/private/tmp/nix-build-keyspersecond-8.9.drv-0/source/KeysPerSecond/build.gradle' line: 6

* What went wrong:
Plugin [id: 'com.github.johnrengelman.shadow', version: '7.1.2'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Plugin Repositories (could not resolve plugin artifact 'com.github.johnrengelman.shadow:com.github.johnrengelman.shadow.gradle.plugin:7.1.2')
  Searched in the following repositories:
    Gradle Central Plugin Repository
    MavenRepo

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 7s</pre>

marytts
<pre>* Where:
Build file '/private/tmp/nix-build-marytts-5.2.1-unstable-2024-10-09.drv-0/source/voice-cmu-slt-hsmm/build.gradle' line: 2

* What went wrong:
Plugin [id: 'de.dfki.mary.component', version: '0.3.2'] was not found in any of the following sources:

- Gradle Core Plugins (plugin is not in 'org.gradle' namespace)
- Plugin Repositories (could not resolve plugin artifact 'de.dfki.mary.component:de.dfki.mary.component.gradle.plugin:0.3.2')
  Searched in the following repositories:
    Gradle Central Plugin Repository

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 20s
2 actionable tasks: 2 executed</pre>

---
### `x86_64-linux`

  :white_check_mark: 32 packages built:

- anyk
- autopsy
- bluej
- conduktor
- corretto11
- corretto11.debug
- corretto17
- corretto17.debug
- corretto21
- corretto21.debug
- fastddsgen
- ganttproject-bin
- gradle_7
- gradle_7-unwrapped
- greenfoot
- javaPackages.openjfx17
- javaPackages.openjfx21
- keyboard-layout-editor
- keyspersecond
- maptool
- marytts
- mcaselector
- microsoft-identity-broker
- minion
- ns-usbloader
- olvid
- pattypan
- pdfsam-basic
- quark-goldleaf
- scenebuilder
- scenic-view
- sportstracker
