From: "nalves599" <nalves599@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keepalived: add openFirewall option
Date: Wed, 29 Nov 2023 16:39:00 +0000
Message-ID: <270467.rc1409579478@nixpkgs.nixlore.dev>
In-Reply-To: <270467.rc1409324376@nixpkgs.nixlore.dev>
References: <270467@nixpkgs.nixlore.dev> <270467.rc1409324376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270467#discussion_r1409579478
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/default.nix b/nixos/modules/services/networking/keepalived/default.nix
> @@ -150,6 +150,14 @@ in
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

Fixed here bd83588
