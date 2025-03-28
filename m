From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmagnet: 0.9.5 -> 0.10.0
Date: Fri, 28 Mar 2025 16:38:38 +0000
Message-ID: <393985.rc2019000191@nixpkgs.nixlore.dev>
In-Reply-To: <393985.patch.19cbdf461bc7@nixpkgs.nixlore.dev>
References: <393985@nixpkgs.nixlore.dev> <393985.patch.19cbdf461bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393985#discussion_r2019000191
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitmagnet/package.nix b/pkgs/by-name/bi/bitmagnet/package.nix
> @@ -33,7 +33,7 @@ buildGo122Module rec {
>      longDescription = ''
>        A self-hosted BitTorrent indexer, DHT crawler, content classifier and torrent search engine with web UI, GraphQL API and Servarr stack integration.
>      '';
> -    homepage = "https://bitmagnet.io/";
> +    homepage = "https://bitmagnet.io";

Kind of a spurious change IMO, but sure.
