From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.@commitlint/config-conventional: drop
Date: Mon, 30 Dec 2024 02:35:04 +0000
Message-ID: <365679.rc1899243815@nixpkgs.nixlore.dev>
In-Reply-To: <365679.patch.7d0d02fc3b5e@nixpkgs.nixlore.dev>
References: <365679@nixpkgs.nixlore.dev> <365679.patch.7d0d02fc3b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365679#discussion_r1899243815
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -39,6 +39,7 @@ mapAliases {
>    "@antora/cli" = pkgs.antora; # Added 2023-05-06
>    "@astrojs/language-server" = pkgs.astro-language-server; # Added 2024-02-12
>    "@bitwarden/cli" = pkgs.bitwarden-cli; # added 2023-07-25
> +  "@commitlint/config-conventional" = throw "@commitlint/config-conventional has been dropped, as it is a library and your JS project should lock it instead."; # added 2024-12-16

Should probably be be the same as the above
