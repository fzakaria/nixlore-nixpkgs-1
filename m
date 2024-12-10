From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Tue, 10 Dec 2024 07:21:51 +0000
Message-ID: <341239.rc1877475895@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.f4a439136b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1877475895
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cmake,
> +  fetchFromGitHub,
> +  lib,
> +  ninja,
> +  stdenv,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
I think that the `finalAttrs` pattern is now recommended.
