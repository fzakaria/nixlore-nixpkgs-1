From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.quicktype.quicktype: init at 12.0.46
Date: Fri, 26 Jan 2024 07:22:46 +0000
Message-ID: <282302.rc1467299027@nixpkgs.nixlore.dev>
In-Reply-To: <282302.rc1467126624@nixpkgs.nixlore.dev>
References: <282302@nixpkgs.nixlore.dev> <282302.rc1467126624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282302#discussion_r1467299027
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -2892,6 +2892,21 @@ let
> [...]
> +          version = "12.0.46";
> +          sha256 = "sha256-NTZ0BujnA+COg5txOLXSZSp8TPD1kZNfZPjnvZUL9lc=";
> +        };
> +        meta = {
> +          description = "Infer types from sample JSON data";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=quicktype.quicktype";
> +          homepage = "https://github.com/glideapps/quicktype";
> +          license = "";

oops, thanks for catching this.
