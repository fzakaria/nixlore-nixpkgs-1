From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.vue-cli: drop
Date: Sun, 14 Jul 2024 16:32:33 +0000
Message-ID: <325110.rc1677166472@nixpkgs.nixlore.dev>
In-Reply-To: <325110.patch.34a8c50f0547@nixpkgs.nixlore.dev>
References: <325110@nixpkgs.nixlore.dev> <325110.patch.34a8c50f0547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325110#discussion_r1677166472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -182,8 +182,8 @@ mapAliases {
>    vscode-html-languageserver-bin = throw "vscode-html-languageserver-bin has been removed since the upstream repository is archived; consider using vscode-langservers-extracted instead."; # added 2024-06-26
>    vscode-json-languageserver-bin = throw "vscode-json-languageserver-bin has been removed since the upstream repository is archived; consider using vscode-langservers-extracted instead."; # added 2024-06-26
>    vscode-langservers-extracted = pkgs.vscode-langservers-extracted; # Added 2023-05-27
> -  vue-cli = self."@vue/cli"; # added 2023-08-18
>    vue-language-server = self.vls; # added 2023-08-20
> +    vue-cli = throw "vue-cli has been removed since upstream no longer recommends using it; consider using create-vue and the new Vite-based tooling instead."; # added 2024-07-12

```suggestion
  vue-cli = throw "vue-cli has been removed since upstream no longer recommends using it; consider using create-vue and the new Vite-based tooling instead."; # added 2024-07-12
```
