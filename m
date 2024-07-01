From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phraze: init at 0.3.11
Date: Mon, 01 Jul 2024 12:22:10 +0000
Message-ID: <323762.rc1660967862@nixpkgs.nixlore.dev>
In-Reply-To: <323762.patch.f2c901e29480@nixpkgs.nixlore.dev>
References: <323762@nixpkgs.nixlore.dev> <323762.patch.f2c901e29480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323762#discussion_r1660967862
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phraze/package.nix b/pkgs/by-name/ph/phraze/package.nix
> @@ -0,0 +1,27 @@
> +{ lib
> +, fetchFromGitHub
> +, rustPlatform
> +,
> +}:

```suggestion
{ 
  lib,
  fetchFromGitHub,
  rustPlatform,
}:

```
