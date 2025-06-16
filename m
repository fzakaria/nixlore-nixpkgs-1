From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotlin: 2.1.20 -> 2.1.21
Date: Mon, 16 Jun 2025 20:20:57 +0000
Message-ID: <406771.c2978000184@nixpkgs.nixlore.dev>
In-Reply-To: <406771@nixpkgs.nixlore.dev>
References: <406771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406771#issuecomment-2978000184
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406771`
Commit: `3165b1b4fb7001cd380247dd95788b8b34f7f8e5`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- pkl

  :white_check_mark: 1 package built:

- kotlin

---

Error logs: `aarch64-darwin`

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

BUILD FAILED in 13s</pre>
