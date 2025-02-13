From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Snort: init at 3.6.3.0
Date: Thu, 13 Feb 2025 10:19:09 +0000
Message-ID: <381363.rc1954223667@nixpkgs.nixlore.dev>
In-Reply-To: <381363.patch.e889770f0081@nixpkgs.nixlore.dev>
References: <381363@nixpkgs.nixlore.dev> <381363.patch.e889770f0081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381363#discussion_r1954223667
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdaq/package.nix b/pkgs/by-name/li/libdaq/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  autoreconfHook,
> +  pkg-config,
> +  libpcap,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Consider using the `finalAttrs` pattern with `mkDerivation`.
Not a blocker.
