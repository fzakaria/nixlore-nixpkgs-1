From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [upgrade] zoxide -> 0.9.7
Date: Fri, 28 Feb 2025 04:23:09 +0000
Message-ID: <385698.rc1974744340@nixpkgs.nixlore.dev>
In-Reply-To: <385698.rc1974725724@nixpkgs.nixlore.dev>
References: <385698@nixpkgs.nixlore.dev> <385698.rc1974725724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385698#discussion_r1974744340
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

`nix-update --version=0.9.7 zoxide` try running that on your branch.
