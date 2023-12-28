From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convoy: remove
Date: Thu, 28 Dec 2023 21:24:46 +0000
Message-ID: <277096.rc1437886920@nixpkgs.nixlore.dev>
In-Reply-To: <277096.patch.a6edc678200d@nixpkgs.nixlore.dev>
References: <277096@nixpkgs.nixlore.dev> <277096.patch.a6edc678200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277096#discussion_r1437886920
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -162,6 +162,7 @@ mapAliases ({
>    compton = throw "'compton' has been renamed to/replaced by 'picom'"; # Converted to throw 2023-09-10
>    concurrencykit = libck; # Added 2021-03
>    connmanPackages = throw "'connmanPackages' was removed and their subpackages/attributes were promoted to top level."; # Added 2023-10-08
> +  convoy = throw "'convoy' has been removed from nixpkgs, as it was archived upstream"; # Added 2023-12-27

No alternatives?
