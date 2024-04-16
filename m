From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.k--kato.intellij-idea-keybindings: init at 1.7.0
Date: Tue, 16 Apr 2024 15:28:26 +0000
Message-ID: <300768.rc1567562070@nixpkgs.nixlore.dev>
In-Reply-To: <300768.patch.57142a23e778@nixpkgs.nixlore.dev>
References: <300768@nixpkgs.nixlore.dev> <300768.patch.57142a23e778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300768#discussion_r1567562070
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2464,6 +2464,22 @@ let
> [...]
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/k--kato.intellij-idea-keybindings/changelog";
> +          description = "Port of IntelliJ IDEA Keybindings, including for WebStorm, PyCharm, PHP Storm, etc.";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=k--kato.intellij-idea-keybindings";
> +          homepage = "https://github.com/kasecato/vscode-intellij-idea-keybindings";
> +          license = lib.licenses.mit;
> +        };

Optional: Consider adding yourself as maintainer of extension. That way you can review/approve whenever the bot proposes an upgrade to it.
