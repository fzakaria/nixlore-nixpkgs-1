From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tshy: init at 3.0.2
Date: Fri, 02 May 2025 07:48:07 +0000
Message-ID: <402982.rc2071233865@nixpkgs.nixlore.dev>
In-Reply-To: <402982.patch.4723eea1ea4c@nixpkgs.nixlore.dev>
References: <402982@nixpkgs.nixlore.dev> <402982.patch.4723eea1ea4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402982#discussion_r2071233865
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
> @@ -13,12 +13,13 @@ let
>      inherit (pkgs)
>        stdenv
>        lib
> +      python2

Why is `python2` added here?
