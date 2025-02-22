From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softflowd: init at 1.1.1
Date: Sat, 22 Feb 2025 00:37:59 +0000
Message-ID: <379809.rc1966351691@nixpkgs.nixlore.dev>
In-Reply-To: <379809.patch.5d6a9de30a5a@nixpkgs.nixlore.dev>
References: <379809@nixpkgs.nixlore.dev> <379809.patch.5d6a9de30a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379809#discussion_r1966351691
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/softflowd/package.nix b/pkgs/by-name/so/softflowd/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  stdenv,
> +  fetchFromGitHub,
> +  autoreconfHook,
> +  libpcap,
> +  gitUpdater,
> +  lib,

```suggestion
  lib,
  stdenv,
  fetchFromGitHub,
  autoreconfHook,
  libpcap,
  gitUpdater,
```
`lib` should always be at the top.
