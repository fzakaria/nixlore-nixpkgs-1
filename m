From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nimble: 0.16.0 -> 0.18.0
Date: Sun, 23 Mar 2025 04:27:31 +0000
Message-ID: <391348.rc2009008375@nixpkgs.nixlore.dev>
In-Reply-To: <391348.patch.c6311dd5d78e@nixpkgs.nixlore.dev>
References: <391348@nixpkgs.nixlore.dev> <391348.patch.c6311dd5d78e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391348#discussion_r2009008375
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
> @@ -32,11 +34,14 @@ buildNimPackage (
>          --suffix PATH : ${lib.makeBinPath [ nim ]}
>      '';
>  
> +    passthru.updateScript = nix-update-script { };
> +
>      meta = {
>        description = "Package manager for the Nim programming language";
>        homepage = "https://github.com/nim-lang/nimble";

```suggestion
      homepage = "https://github.com/nim-lang/nimble";
      changelog = "https://github.com/nim-lang/nimble/releases/tag/v${final.version}";
```
