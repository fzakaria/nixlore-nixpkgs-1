From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions: Add various C# extensions
Date: Sun, 28 Jul 2024 14:52:22 +0000
Message-ID: <329948.rc1694263194@nixpkgs.nixlore.dev>
In-Reply-To: <329948.patch.79b30f904c34@nixpkgs.nixlore.dev>
References: <329948@nixpkgs.nixlore.dev> <329948.patch.79b30f904c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329948#discussion_r1694263194
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3109,6 +3121,62 @@ let
> [...]
> +      ms-dotnettools.vscode-dotnet-runtime = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          name = "vscode-dotnet-runtime";
> +          publisher = "ms-dotnettools";
> +          version = "2.1.1";
> +          hash = "sha256-k14bjWITPDduJi79W59SnMV2TFNRCeAymhs6u1Y0vzk=";
> +        };
> +        meta = {

Meta is incomplete.
