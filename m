From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] temurin-{,jre-}bin-23: drop, open{jdk,jfx}23: drop
Date: Fri, 06 Jun 2025 19:57:28 +0000
Message-ID: <403247.c2950654338@nixpkgs.nixlore.dev>
In-Reply-To: <403247@nixpkgs.nixlore.dev>
References: <403247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403247#issuecomment-2950654338
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403247`
Commit: `30e5edd46f284083155d1695a8c4691d71bf4e40`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- jextract

  :x: 7 packages failed to build:

- bisq2
- cryptomator
- ed-odyssey-materials-helper
- jabref
- moneydance
- sparrow
- sparrow-unwrapped

  :white_check_mark: 6 packages built:

- cratedb
- javaPackages.openjfx24
- komga
- nixpkgs-manual
- recaf-launcher
- weasis

---

Error logs: `x86_64-linux`

ed-odyssey-materials-helper
<pre>Could not determine the dependencies of task ':application:compileJava'.
> Could not resolve all dependencies for configuration ':application:compileClasspath'.
   > Failed to calculate the value of task ':application:compileJava' property 'javaCompiler'.
      > Cannot find a Java installation on your machine (Linux 6.12.32 amd64) matching: {languageVersion=23, vendor=any vendor, implementation=vendor-specific, nativeImageCapable=false}. Toolchain download repositories have not been configured.

* Try:
> Learn more about toolchain auto-detection and auto-provisioning at https://docs.gradle.org/8.14.1/userguide/toolchains.html#sec:auto_detection.
> Learn more about toolchain repositories at https://docs.gradle.org/8.14.1/userguide/toolchains.html#sub:download_repositories.
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.
> Get more help at https://help.gradle.org.

Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0.

You can use '--warning-mode all' to show the individual deprecation warnings and determine if they come from your own scripts or plugins.

For more on this, please refer to https://docs.gradle.org/8.14.1/userguide/command_line_interface.html#sec:command_line_warnings in the Gradle documentation.

BUILD FAILED in 25s</pre>
