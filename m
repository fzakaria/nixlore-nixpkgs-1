From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add data dir config for meilisearch
Date: Tue, 31 Dec 2024 19:02:02 +0000
Message-ID: <369216.rc1900236788@nixpkgs.nixlore.dev>
In-Reply-To: <369216.patch.d07257638e51@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev> <369216.patch.d07257638e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216#discussion_r1900236788
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -64,6 +58,15 @@ in
>        type = with types; nullOr path;
>      };
>  
> +    datadir = mkOption {

I think it should be `dataDir` by [convention](https://search.nixos.org/options?channel=24.11&size=50&sort=relevance&type=packages&query=datadir).
