From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-ui: 0.27.7 -> 0.27.8
Date: Fri, 24 May 2024 07:42:47 +0000
Message-ID: <314089.rc1613011629@nixpkgs.nixlore.dev>
In-Reply-To: <314089.patch.2fb78f1ac0a5@nixpkgs.nixlore.dev>
References: <314089@nixpkgs.nixlore.dev> <314089.patch.2fb78f1ac0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314089#discussion_r1613011629
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
> @@ -31,16 +31,16 @@ let
>  in
>  buildGoModule rec {
>    pname = "netbird";
> -  version = "0.27.7";
> +  version = "0.27.8";

0.27.9 has been released just a few hrs ago: https://github.com/netbirdio/netbird/releases/tag/v0.27.9
