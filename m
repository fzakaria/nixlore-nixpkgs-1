From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinymist: 0.11.9 -> 0.11.10
Date: Sun, 26 May 2024 08:27:13 +0000
Message-ID: <314789.rc1615130220@nixpkgs.nixlore.dev>
In-Reply-To: <314789.rc1615099998@nixpkgs.nixlore.dev>
References: <314789@nixpkgs.nixlore.dev> <314789.rc1615099998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314789#discussion_r1615130220
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix b/pkgs/applications/editors/vscode/extensions/myriad-dreamin.tinymist/default.nix
> @@ -10,10 +10,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
>    mktplcRef = {
>      name = "tinymist";
>      publisher = "myriad-dreamin";
> -    # Please update the corresponding binary (tinymist) when updating
> -    # this extension.
> -    version = "0.11.9";
> -    hash = "sha256-h49SI/KoA5sbLIkJreZoux7mTIhGZ7HqtgE1EAh3vYM=";
> +    inherit (tinymist) version;

;)
