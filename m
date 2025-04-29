From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.sunshaoce.risc-v: init at 1.9.1
Date: Tue, 29 Apr 2025 12:10:36 +0000
Message-ID: <402784.rc2066187280@nixpkgs.nixlore.dev>
In-Reply-To: <402784.patch.930b4ae8666f@nixpkgs.nixlore.dev>
References: <402784@nixpkgs.nixlore.dev> <402784.patch.930b4ae8666f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402784#discussion_r2066187280
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4725,6 +4725,22 @@ let
> [...]
>        };
>  
> +      sunshaoce.risc-v = buildVscodeMarketplaceExtension {
> +        mktplcRef = {
> +          hash = "sha256-d6sf7is/vAiP11KdPlwbtqz3FZOvidlxj9yHHJAb5vU=";
> +          name = "risc-v";
> +          publisher = "sunshaoce";
> +          version = "1.158.10";

```suggestion
          version = "1.159.1";
```
There is a new version out there.
