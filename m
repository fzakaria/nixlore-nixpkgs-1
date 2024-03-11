From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vlanguage.vscode-vlang: init 0.1.14
Date: Mon, 11 Mar 2024 08:56:56 +0000
Message-ID: <294928.rc1519344020@nixpkgs.nixlore.dev>
In-Reply-To: <294928.patch.27e93adb82c0@nixpkgs.nixlore.dev>
References: <294928@nixpkgs.nixlore.dev> <294928.patch.27e93adb82c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294928#discussion_r1519344020
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4080,6 +4080,23 @@ let
> [...]
> +        };
> +        meta = {
> +          description = "V language support (syntax highlighting, formatter, snippets) for Visual Studio Code.";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=vlanguage.vscode-vlang";
> +          homepage = "https://github.com/vlang/vscode-vlang";
> +          license = lib.licenses.mit;
> +          maintainers = [ lib.maintainers.themaxmur ];
> +          platforms = [ "x86_64-linux" "aarch64-darwin" ];

I just notice that you are limiting this extension to these 2 platforms only. Why ?

You did the same with your previous PR and I forgot to ask you.
