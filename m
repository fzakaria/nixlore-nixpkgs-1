From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vsliveshare.vsliveshare: 1.0.5900 -> 1.0.5918
Date: Fri, 05 Apr 2024 20:58:22 +0000
Message-ID: <301921.rc1554290341@nixpkgs.nixlore.dev>
In-Reply-To: <301921.rc1554282435@nixpkgs.nixlore.dev>
References: <301921@nixpkgs.nixlore.dev> <301921.rc1554282435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301921#discussion_r1554290341
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3210,7 +3211,26 @@ let
> [...]
> +
> +        postPatch = ''
> +          substituteInPlace extension.js \
> +            --replace-fail '"xsel"' '"${xsel}/bin/xsel"'
> +        '';
> +
> +        meta = {
> +          description = "Real-time collaborative development for VS Code";

Added that, thanks for the suggestion!
