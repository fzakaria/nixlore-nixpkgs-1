From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgres-lsp: unstable-2024-01-11 -> 0-unstable-2024-03-24
Date: Wed, 27 Mar 2024 08:22:32 +0000
Message-ID: <299432.rc1540649442@nixpkgs.nixlore.dev>
In-Reply-To: <299432.patch.2b7d08ce8934@nixpkgs.nixlore.dev>
References: <299432@nixpkgs.nixlore.dev> <299432.patch.2b7d08ce8934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299432#discussion_r1540649442
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/postgres-lsp/default.nix b/pkgs/development/tools/language-servers/postgres-lsp/default.nix
> @@ -6,17 +6,17 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "postgres-lsp";
> -  version = "unstable-2024-01-11";
> +  version = "unstable-2024-03-24";

```suggestion
  version = "0-unstable-2024-03-24";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
