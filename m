From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: split router into a separate file and remove `with lib;` antipattern
Date: Sat, 30 Mar 2024 20:30:48 +0000
Message-ID: <296500.rc1545492989@nixpkgs.nixlore.dev>
In-Reply-To: <296500.rc1543878731@nixpkgs.nixlore.dev>
References: <296500@nixpkgs.nixlore.dev> <296500.rc1543878731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296500#discussion_r1545492989
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
> @@ -819,34 +690,33 @@ let
>            '';
>          };
>        };
> -      nodes.client_with_privacy = { pkgs, ... }: with pkgs.lib; {
> +      nodes.client_with_privacy = {

I'll ignore that since other tests do it as well and imo it is cleaner without having it.
