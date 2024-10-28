From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.PollywogGames.pico8-ls: init at 0.5.5
Date: Mon, 28 Oct 2024 11:33:27 +0000
Message-ID: <350911.rc1818903243@nixpkgs.nixlore.dev>
In-Reply-To: <350911.patch.3ebb8fda0975@nixpkgs.nixlore.dev>
References: <350911@nixpkgs.nixlore.dev> <350911.patch.3ebb8fda0975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350911#discussion_r1818903243
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3888,6 +3888,23 @@ let
> [...]
> +          name = "pico8-ls";
> +          publisher = "PollywogGames";
> +          version = "0.5.5";
> +          hash = "sha256-MTIBCZcqJ+Dq1ECTkj24QIrg4MqT/xWcyYkp6vJRlnM=";
> +        };
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items/PollywogGames.pico8-ls/changelog";
> +          description = "VSCode extension for full language support for the PICO-8 dialect of Lua.";

```suggestion
          description = "VSCode extension for full language support for the PICO-8 dialect of Lua";
```
