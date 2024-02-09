From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gokey: init at 0.1.2-unstable-2023-11-16
Date: Fri, 09 Feb 2024 09:05:20 +0000
Message-ID: <286320.rc1484044213@nixpkgs.nixlore.dev>
In-Reply-To: <286320.rc1483482782@nixpkgs.nixlore.dev>
References: <286320@nixpkgs.nixlore.dev> <286320.rc1483482782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286320#discussion_r1484044213
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gokey/package.nix b/pkgs/by-name/go/gokey/package.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +buildGoModule {
> +  pname = "gokey";
> +  version = "0.1.2-unstable-2023-11-16";
> +  src = fetchFromGitHub {

We're good, it's a minor thing - just wanted to add my perspective. Thanks for giving yours, your review work and staying friendly. Appreciated!
