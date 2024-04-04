From: "Raroh73" <Raroh73@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.timonwong.shellcheck: 0.26.3 -> 0.37.0
Date: Thu, 04 Apr 2024 12:46:30 +0000
Message-ID: <300948.rc1551613534@nixpkgs.nixlore.dev>
In-Reply-To: <300948.rc1551321302@nixpkgs.nixlore.dev>
References: <300948@nixpkgs.nixlore.dev> <300948.rc1551321302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300948#discussion_r1551613534
X-GitHub-Login: Raroh73
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4209,16 +4209,20 @@ let
> [...]
>          };
>          nativeBuildInputs = [ jq moreutils ];
>          postInstall = ''
>            cd "$out/$installPrefix"
>            jq '.contributes.configuration.properties."shellcheck.executablePath".default = "${shellcheck}/bin/shellcheck"' package.json | sponge package.json
>          '';
>          meta = {
> +          description = "Integrates ShellCheck into VS Code, a linter for Shell scripts.";

Fixed.
