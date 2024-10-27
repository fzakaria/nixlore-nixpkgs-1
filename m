From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sun, 27 Oct 2024 18:32:57 +0000
Message-ID: <347194.rc1818156670@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818065950@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818065950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1818156670
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pypa-build-hook.sh b/pkgs/development/interpreters/python/hooks/pypa-build-hook.sh
> @@ -1,14 +1,30 @@
>  # Setup hook to use for pypa/build projects
> +# shellcheck shell=bash
> +

> Alternatively, split out the shellcheck related changes consistently in separate commits. But as long as the changes are basically just adding the `shellcheck shell=bash` and maybe a disable here and there, I think it's fine to put them in the same.

I thought I had split them already, but `pipBuildHook` and `pipInstallHook` seem to have slipped off my radar.
