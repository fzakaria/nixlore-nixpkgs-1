From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vscode-extensions: add new extensions
Date: Mon, 11 Mar 2024 15:18:31 +0000
Message-ID: <294992.rc1519900232@nixpkgs.nixlore.dev>
In-Reply-To: <294992.patch.cc223b7de6a9@nixpkgs.nixlore.dev>
References: <294992@nixpkgs.nixlore.dev> <294992.patch.cc223b7de6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294992#discussion_r1519900232
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3280,6 +3408,22 @@ let
> [...]
> +          version = "0.1.9";
> +          sha256 = "sha256-KQiSD18W9NnsqhRt+XM3ko70u4zX4enn3OpMt0ebViU=";
> +        };
> +        meta = {
> +          description = "C/C++ must-have highlighter that understands many coding styles and APIs. Use with 'Reloaded Themes' extension.";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=reloadedextensions.reloaded-cpp";
> +          homepage = "https://github.com/kobalicek/reloaded-cpp";
> +          license = lib.licenses.unlicense;

This is licensed under the mit license and not the unlicense license.

```suggestion
          license = lib.licenses.mit;
```
