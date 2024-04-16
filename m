From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.k--kato.intellij-idea-keybindings: init at 1.7.0
Date: Tue, 16 Apr 2024 15:29:06 +0000
Message-ID: <300768.rc1567563203@nixpkgs.nixlore.dev>
In-Reply-To: <300768.patch.57142a23e778@nixpkgs.nixlore.dev>
References: <300768@nixpkgs.nixlore.dev> <300768.patch.57142a23e778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300768#discussion_r1567563203
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2464,6 +2464,22 @@ let
> [...]
>        };
>  
> +      k--kato.intellij-idea-keybindings = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "intellij-idea-keybindings";
> +          publisher = "k--kato";
> +          version = "1.6.1";
> +          sha256 = "X+jMqn8R6DxIjTb4v5HTRTYMmWmZiBRXdXOxCb0wwGU=";

Please replace `sha256` with `hash`. And use SRI Hash.
