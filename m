From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: remove tomfitzhenry as maintainer
Date: Thu, 15 May 2025 17:47:24 +0000
Message-ID: <407356.rc2091694426@nixpkgs.nixlore.dev>
In-Reply-To: <407356.patch.8c469ad5922b@nixpkgs.nixlore.dev>
References: <407356@nixpkgs.nixlore.dev> <407356.patch.8c469ad5922b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407356#discussion_r2091694426
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/spiped.nix b/nixos/tests/spiped.nix
> @@ -4,9 +4,6 @@ let
>  in
>  {
>    name = "spiped";
> -  meta = with pkgs.lib.maintainers; {
> -    maintainers = [ tomfitzhenry ];

Leaving an empty list is better.
