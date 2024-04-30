From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gophish: init at 0.12.1
Date: Tue, 30 Apr 2024 10:40:24 +0000
Message-ID: <302110.rc1584557293@nixpkgs.nixlore.dev>
In-Reply-To: <302110.rc1581843199@nixpkgs.nixlore.dev>
References: <302110@nixpkgs.nixlore.dev> <302110.rc1581843199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302110#discussion_r1584557293
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophish/package.nix b/pkgs/by-name/go/gophish/package.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}: buildGoModule rec {

fixed, thank you for the review! :) if there's absolutely anything else then please lmk
