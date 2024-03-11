From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vscode-extensions: add new extensions
Date: Mon, 11 Mar 2024 15:32:30 +0000
Message-ID: <294992.rc1519923607@nixpkgs.nixlore.dev>
In-Reply-To: <294992.patch.cc223b7de6a9@nixpkgs.nixlore.dev>
References: <294992@nixpkgs.nixlore.dev> <294992.patch.cc223b7de6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294992#discussion_r1519923607
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2016,6 +2096,22 @@ let
> [...]
> +          version = "1.6.6";
> +          sha256 = "sha256-SPcSnS7LnRL5gdiJIVsFaN7eccrUHSj9uQYIQZllm0M=";
> +        };
> +        meta = {
> +          description = "This unofficial extension integrates Draw.io into VS Code.";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=hediet.vscode-drawio";
> +          homepage = "https://github.com/hediet/vscode-drawio";
> +          license = lib.licenses.gpl3;

Missed this before, but gpl3 is deprecated and either gpl3Plus or gpl3Only should be used instead.
