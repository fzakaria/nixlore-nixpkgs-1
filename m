From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitimasu: init at 0-unstable-2023-10-24
Date: Thu, 21 Nov 2024 21:59:11 +0000
Message-ID: <357618.rc1852964584@nixpkgs.nixlore.dev>
In-Reply-To: <357618.patch.4b05e36cf3c3@nixpkgs.nixlore.dev>
References: <357618@nixpkgs.nixlore.dev> <357618.patch.4b05e36cf3c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357618#discussion_r1852964584
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitimasu/package.nix b/pkgs/by-name/mi/mitimasu/package.nix
> @@ -0,0 +1,35 @@
> +{
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  lib,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "mitimasu";
> +  version = "2023-10-24";

```suggestion
  version = "0-unstable-2023-10-24";
```
