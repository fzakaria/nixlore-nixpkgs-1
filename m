From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tshy: init at 3.0.2
Date: Sun, 22 Jun 2025 16:12:16 +0000
Message-ID: <402982.rc2160393127@nixpkgs.nixlore.dev>
In-Reply-To: <402982.rc2071233865@nixpkgs.nixlore.dev>
References: <402982@nixpkgs.nixlore.dev> <402982.rc2071233865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402982#discussion_r2160393127
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
> @@ -13,12 +13,13 @@ let
>      inherit (pkgs)
>        stdenv
>        lib
> +      python2

I don't know, it is a result of running the node packages update command.

It seems to be required by `node-env.nix`.
