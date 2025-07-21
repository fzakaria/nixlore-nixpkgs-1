From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Mon, 21 Jul 2025 11:32:38 +0000
Message-ID: <419116.rc2218921167@nixpkgs.nixlore.dev>
In-Reply-To: <419116.patch.68104f05895e@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.patch.68104f05895e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2218921167
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
> @@ -1,14 +1,13 @@
> [...]
>  
> -renode.overrideAttrs (
> +renode-bin.overrideAttrs (
>    finalAttrs: _: {
>      pname = "renode-unstable";
> -    version = "1.15.3+20250711gitb35bde0fb";
> -
> +    version = "1.15.3+20250707gita02ab2a10";

I think that you are changing the version by mistake, so you shouldn't do that. Please preserve the original one while renaming the recipe.
