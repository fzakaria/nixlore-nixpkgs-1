From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 07 Aug 2025 09:03:45 +0000
Message-ID: <416148.rc2259636153@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2258846523@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2258846523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2259636153
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pangolin.nix b/nixos/tests/pangolin.nix
> @@ -0,0 +1,30 @@
> +{ lib, ... }:
> +{
> +  name = "pangolin";
> +  meta.maintainers = with lib.maintainers; [ jackr ];
> +
> +  nodes.machine = {
> +    environment.etc."nixos/secrets/pangolin.env".text = ''
> +      USERS_SERVERADMIN_PASSWORD=Password123!

Damn, I forgot about that. Well, was going to have to rewrite the test at some point.
