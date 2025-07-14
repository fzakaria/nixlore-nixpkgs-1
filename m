From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 1.100.1 -> 1.101.2
Date: Mon, 14 Jul 2025 13:57:06 +0000
Message-ID: <424639.rc2205016886@nixpkgs.nixlore.dev>
In-Reply-To: <424639.rc2204695952@nixpkgs.nixlore.dev>
References: <424639@nixpkgs.nixlore.dev> <424639.rc2204695952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424639#discussion_r2205016886
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,18 +17,18 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "n8n";
> -  version = "1.100.1";
> +  version = "1.101.2";

https://github.com/user-attachments/assets/cf6e3bdd-96f9-4f4e-9bcb-a30a3b8faba3

I also disabled nixfmt on purpose in neovim because it was trying to reformat the file, but a check is now failing on my PR.
I was assuming that creating a PR with reformatted file could be refused, and reverted later if the bot keeps using its own format.
Should I re-enable nixfmt and add a commit to fix the formatting ?

Edit: realized I had incorrectly reformated the maintainers list, so I went and rewrote the 2 commits and forced-pushed my PR
