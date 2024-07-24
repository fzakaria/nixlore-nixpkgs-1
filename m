From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neocmakelsp: add darwin support
Date: Wed, 24 Jul 2024 03:57:35 +0000
Message-ID: <313409.rc1689071336@nixpkgs.nixlore.dev>
In-Reply-To: <313409.patch.c84934f2cf3f@nixpkgs.nixlore.dev>
References: <313409@nixpkgs.nixlore.dev> <313409.patch.c84934f2cf3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313409#discussion_r1689071336
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/neocmakelsp/default.nix b/pkgs/development/tools/language-servers/neocmakelsp/default.nix
> @@ -20,8 +20,8 @@ rustPlatform.buildRustPackage rec {
>      description = "A cmake lsp based on tower-lsp and treesitter";

```suggestion
    description = "CMake lsp based on tower-lsp and treesitter";
```
