From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: add option for flattening rulesetFile
Date: Sun, 04 Feb 2024 06:26:41 +0000
Message-ID: <285813.rc1477186855@nixpkgs.nixlore.dev>
In-Reply-To: <285813.patch.e686847d2064@nixpkgs.nixlore.dev>
References: <285813@nixpkgs.nixlore.dev> <285813.patch.e686847d2064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285813#discussion_r1477186855
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -185,6 +185,19 @@ in
>            can be loaded using "nft -f".  The ruleset is updated atomically.
>          '';
>      };
> +
> +    networking.nftables.rulesetFileFlatten = mkOption {

```suggestion
    networking.nftables.flattenRulesetFile = mkOption {
```
