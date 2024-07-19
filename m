From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotree: init at 0.2.0
Date: Fri, 19 Jul 2024 19:55:42 +0000
Message-ID: <328387.rc1684920402@nixpkgs.nixlore.dev>
In-Reply-To: <328387.patch.9026772ba442@nixpkgs.nixlore.dev>
References: <328387@nixpkgs.nixlore.dev> <328387.patch.9026772ba442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328387#discussion_r1684920402
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotree/package.nix b/pkgs/by-name/go/gotree/package.nix
> @@ -0,0 +1,24 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "gotree";
> +  version = "0.1.0";

Mind updating to version [0.2.0](https://github.com/elbachir-one/gt/releases/tag/v0.2.0), which was released recently.

Please also update the commit message, the PR title, and `src.hash` below 🙂
