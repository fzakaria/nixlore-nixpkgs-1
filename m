From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions.pkief.material-{icon-theme,product-icons}: bump versions
Date: Wed, 03 Apr 2024 20:11:26 +0000
Message-ID: <274852.rc1550392525@nixpkgs.nixlore.dev>
In-Reply-To: <274852.patch.3407cc90c384@nixpkgs.nixlore.dev>
References: <274852@nixpkgs.nixlore.dev> <274852.patch.3407cc90c384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274852#discussion_r1550392525
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3327,23 +3327,29 @@ let
> [...]
>            publisher = "PKief";
> -          version = "4.31.0";
> -          sha256 = "0rn4dyqr46wbgi4k27ni6a6i3pa83gyaprhds5rlndjaw90iakb4";
> +          version = "4.34.0";
> +          sha256 = "sha256-xxOEUvMjqJbl8lONB/So2NoIAVPOxysTq2YQY3iHGqo=";
>          };
>          meta = {
> +          description = "Material Design file/folder icon theme for VSCode";

`changelog`, `downloadPage` is missing
