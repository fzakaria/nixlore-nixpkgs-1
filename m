From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.vue-cli: drop
Date: Sat, 13 Jul 2024 02:13:40 +0000
Message-ID: <325110.rc1676687416@nixpkgs.nixlore.dev>
In-Reply-To: <325110.patch.34a8c50f0547@nixpkgs.nixlore.dev>
References: <325110@nixpkgs.nixlore.dev> <325110.patch.34a8c50f0547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325110#discussion_r1676687416
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -182,7 +182,6 @@ mapAliases {
>    vscode-html-languageserver-bin = throw "vscode-html-languageserver-bin has been removed since the upstream repository is archived; consider using vscode-langservers-extracted instead."; # added 2024-06-26
>    vscode-json-languageserver-bin = throw "vscode-json-languageserver-bin has been removed since the upstream repository is archived; consider using vscode-langservers-extracted instead."; # added 2024-06-26
>    vscode-langservers-extracted = pkgs.vscode-langservers-extracted; # Added 2023-05-27
> -  vue-cli = self."@vue/cli"; # added 2023-08-18

This should become a `throw` instead. See examples a couple of lines up
