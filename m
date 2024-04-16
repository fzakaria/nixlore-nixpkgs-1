From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.k--kato.intellij-idea-keybindings: init at 1.7.0
Date: Tue, 16 Apr 2024 15:27:40 +0000
Message-ID: <300768.rc1567560657@nixpkgs.nixlore.dev>
In-Reply-To: <300768.patch.57142a23e778@nixpkgs.nixlore.dev>
References: <300768@nixpkgs.nixlore.dev> <300768.patch.57142a23e778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300768#discussion_r1567560657
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2464,6 +2464,22 @@ let
> [...]
> +          name = "intellij-idea-keybindings";
> +          publisher = "k--kato";
> +          version = "1.6.1";
> +          sha256 = "X+jMqn8R6DxIjTb4v5HTRTYMmWmZiBRXdXOxCb0wwGU=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/k--kato.intellij-idea-keybindings/changelog";
> +          description = "Port of IntelliJ IDEA Keybindings, including for WebStorm, PyCharm, PHP Storm, etc.";

* Add `Visual Studio Code extension` to description.
* Description should not end in a dot (`.`).
