From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.sunshaoce.risc-v: init at 1.9.1
Date: Tue, 29 Apr 2025 12:09:37 +0000
Message-ID: <402784.rc2066185287@nixpkgs.nixlore.dev>
In-Reply-To: <402784.patch.930b4ae8666f@nixpkgs.nixlore.dev>
References: <402784@nixpkgs.nixlore.dev> <402784.patch.930b4ae8666f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402784#discussion_r2066185287
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4725,6 +4725,22 @@ let
> [...]
> +        mktplcRef = {
> +          hash = "sha256-d6sf7is/vAiP11KdPlwbtqz3FZOvidlxj9yHHJAb5vU=";
> +          name = "risc-v";
> +          publisher = "sunshaoce";
> +          version = "1.158.10";
> +        };
> +        meta = {
> +          description = "Most Comprehensive RISC-V ASM Highlighting";

```suggestion
          description = "Visual Studio Code extension for RISC-V ASM Highlighting";
```
