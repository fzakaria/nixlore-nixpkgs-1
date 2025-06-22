From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tshy: init at 3.0.2
Date: Sun, 22 Jun 2025 16:13:06 +0000
Message-ID: <402982.rc2160393353@nixpkgs.nixlore.dev>
In-Reply-To: <402982.rc2071233577@nixpkgs.nixlore.dev>
References: <402982@nixpkgs.nixlore.dev> <402982.rc2071233577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402982#discussion_r2160393353
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -547,8 +551,8 @@ let
>              python
>              nodejs
>            ]
> -          ++ lib.optional (stdenv.hostPlatform.isLinux) pkgs.util-linux
> -          ++ lib.optional (stdenv.hostPlatform.isDarwin) libtool
> +          ++ lib.optional (stdenv.isLinux) utillinux

Done. This change is the result of running the node packages update command. Maybe we should have a look at why it does this.
