From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firewall/nat: use --or-mark and mask to allow other bitmarks to coexist on packets
Date: Sun, 13 Jul 2025 19:32:57 +0000
Message-ID: <329728.rc2203502145@nixpkgs.nixlore.dev>
In-Reply-To: <329728.rc2190364153@nixpkgs.nixlore.dev>
References: <329728@nixpkgs.nixlore.dev> <329728.rc2190364153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329728#discussion_r2203502145
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nat-iptables.nix b/nixos/modules/services/networking/nat-iptables.nix
> @@ -64,7 +64,7 @@ let
>  
>        # NAT the marked packets.
>        ${optionalString (cfg.internalInterfaces != [ ]) ''

Without the test it's difficult to make sure that your changes aren't breaking anything and that they also actually make any difference
