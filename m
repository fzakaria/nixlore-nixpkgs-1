From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [upgrade] zoxide -> 0.9.7
Date: Fri, 28 Feb 2025 03:55:54 +0000
Message-ID: <385698.rc1974725724@nixpkgs.nixlore.dev>
In-Reply-To: <385698.patch.a31d0c139b6d@nixpkgs.nixlore.dev>
References: <385698@nixpkgs.nixlore.dev> <385698.patch.a31d0c139b6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385698#discussion_r1974725724
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoxide/package.nix b/pkgs/by-name/zo/zoxide/package.nix
> @@ -11,13 +11,13 @@
> [...]
> +  version = "0.9.7";
>  
>    src = fetchFromGitHub {
>      owner = "ajeetdsouza";
>      repo = "zoxide";
>      tag = "v${version}";
> -    hash = "sha256-3XC5K4OlituoFMPN9yJkYi+tkH6M0KK5jVAGdr/GLd0=";
> +    hash = "sha256-+QZpLMlHOZdbKLFYOUOIRZHvIsbMDdstj9oGzyEGVxk=";

https://github.com/NixOS/nixpkgs/blob/f61bd35c9f3711d85a39a1acffb3f85d2f521e1d/pkgs/by-name/zo/zoxide/package.nix#L33

shows what the cargoHash should be for this version
