From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPackages.committed: init at 1.0.20
Date: Mon, 06 May 2024 13:18:29 +0000
Message-ID: <309555.rc1591003495@nixpkgs.nixlore.dev>
In-Reply-To: <309555.patch.89bf810b12c0@nixpkgs.nixlore.dev>
References: <309555@nixpkgs.nixlore.dev> <309555.patch.89bf810b12c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309555#discussion_r1591003495
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchFromGitHub, rustPlatform }:
> +rustPlatform.buildRustPackage rec {
> +  pname = "committed";
> +  version = "v1.0.20";

```suggestion
  version = "1.0.20";
```
