From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.gracefulpotato.gruvbox-ish: init at 0.5.18
Date: Tue, 03 Sep 2024 08:28:29 +0000
Message-ID: <338736.rc1741649783@nixpkgs.nixlore.dev>
In-Reply-To: <338736.patch.d9260f2c1bb7@nixpkgs.nixlore.dev>
References: <338736@nixpkgs.nixlore.dev> <338736.patch.d9260f2c1bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338736#discussion_r1741649783
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2163,6 +2163,23 @@ let
> [...]
> +          name = "gruvbox-ish";
> +          publisher = "GracefulPotato";
> +          version = "0.5.18";
> +          hash = "sha256-cV8Waun91SF5hdCIA+CSDkkaqBuT7qyEdvtA6GGdkrk=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/GracefulPotato.gruvbox-ish/changelog";
> +          description = "Gruvbox-like theme";

VSCode extension providing the gruvbox-like theme
