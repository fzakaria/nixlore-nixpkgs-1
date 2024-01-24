From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] payloadsallthethings: init at 3.0-unstable-2024-01-21
Date: Wed, 24 Jan 2024 23:08:17 +0000
Message-ID: <283621.rc1465652551@nixpkgs.nixlore.dev>
In-Reply-To: <283621.patch.8adaa32ad38d@nixpkgs.nixlore.dev>
References: <283621@nixpkgs.nixlore.dev> <283621.patch.8adaa32ad38d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283621#discussion_r1465652551
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/payloadsallthethings/package.nix b/pkgs/by-name/pa/payloadsallthethings/package.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenvNoCC
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "payloadsallthethings";
> +  version = "1894.97cfeee";

```suggestion
  version = "unstable-2024-01-21";
```
