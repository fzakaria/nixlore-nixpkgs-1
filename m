From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailsy: init at 5.0.0
Date: Mon, 19 Aug 2024 20:19:15 +0000
Message-ID: <332859.rc1722304258@nixpkgs.nixlore.dev>
In-Reply-To: <332859.patch.53798727067f@nixpkgs.nixlore.dev>
References: <332859@nixpkgs.nixlore.dev> <332859.patch.53798727067f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332859#discussion_r1722304258
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailsy/package.nix b/pkgs/by-name/ma/mailsy/package.nix
> @@ -0,0 +1,32 @@
> +{ lib, buildNpmPackage, fetchFromGitHub, }:

I think you used the wrong formatter. The nixfmt you should use is [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nixfmt-rfc-style)

```suggestion
{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:
```
