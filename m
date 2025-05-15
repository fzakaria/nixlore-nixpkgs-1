From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: deprecate zotero_7 alias
Date: Thu, 15 May 2025 19:07:02 +0000
Message-ID: <407297.rc2091807277@nixpkgs.nixlore.dev>
In-Reply-To: <407297.rc2091704390@nixpkgs.nixlore.dev>
References: <407297@nixpkgs.nixlore.dev> <407297.rc2091704390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407297#discussion_r2091807277
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2050,6 +2050,7 @@ mapAliases {
>    zinc = zincsearch; # Added 2023-05-28
>    zk-shell = throw "zk-shell has been removed as it was broken and unmaintained"; # Added 2024-08-10
>    zkg = throw "'zkg' has been replaced by 'zeek'";
> +  zotero_7 = throw "'zotero_7' has been renamed to/replaced by 'zotero'"; # Added 2025-05-15

> We need to give users an indication that it will be / is removed

That's what `allowAliases = false` does.

But I'm fine with either honestly.
