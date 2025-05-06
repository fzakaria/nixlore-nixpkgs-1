From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Tue, 06 May 2025 11:38:08 +0000
Message-ID: <370444.rc2075279543@nixpkgs.nixlore.dev>
In-Reply-To: <370444.rc2020815565@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.rc2020815565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r2075279543
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/options.nix b/nixos/modules/system/vars/options.nix
> @@ -0,0 +1,185 @@
> [...]
> +  lib,
> +  config,
> +  pkgs,
> +  ...
> +}:
> +{
> +  options.vars = {
> +    settings = {

I understand it's the provider-specific settings, similar in spirit to [how SelfHostBlocks does it](https://github.com/ibizaman/selfhostblocks/blob/c2148eda7704bdb6aa097df05ec5aac0d2285b2b/modules/contracts/default.nix#L16-L23), except here it's (IMO correctly) in terms of modules.
