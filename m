From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jackmacwindows.vscode-computercraft: init at 1.1.1
Date: Wed, 08 May 2024 23:20:06 +0000
Message-ID: <309971.rc1594800245@nixpkgs.nixlore.dev>
In-Reply-To: <309971.rc1594779969@nixpkgs.nixlore.dev>
References: <309971@nixpkgs.nixlore.dev> <309971.rc1594779969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309971#discussion_r1594800245
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2234,6 +2234,26 @@ let
> [...]
> +          hash = "sha256-ec1I3oQ06iMdSUcqf8yA3GjE7Aqa0PiLzRQLwFcL0KU=";
> +        };
> +        postInstall = ''
> +          # Remove superflouous images to reduce closure size
> +          rm $out/$installPrefix/images/*.gif
> +        '';
> +        meta = {
> +          description = "Adds autocompletion for ComputerCraft/CC: Tweaked APIs to Visual Studio Code";

Fixed.
