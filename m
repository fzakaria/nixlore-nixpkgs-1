From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add data dir config for meilisearch
Date: Fri, 28 Feb 2025 19:47:42 +0000
Message-ID: <369216.rc1975936447@nixpkgs.nixlore.dev>
In-Reply-To: <369216.rc1900236788@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev> <369216.rc1900236788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216#discussion_r1975936447
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -64,6 +58,15 @@ in
>        type = with types; nullOr path;
>      };
>  
> +    datadir = mkOption {

done
