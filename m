From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Sat, 23 Nov 2024 19:52:16 +0000
Message-ID: <343743.rc1855258360@nixpkgs.nixlore.dev>
In-Reply-To: <343743.patch.6a49785456ac@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev> <343743.patch.6a49785456ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#discussion_r1855258360
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
> @@ -4,13 +4,14 @@
> [...]
> +  version = "119";
>  
>    src = fetchFromGitHub {
>      owner = "WebAssembly";
>      repo = "binaryen";
>      rev = "version_${version}";
> -    hash = "sha256-akMW3S2/qUyLK8F77EtnaXPDXvIMpkGfNB2jOD6hQho=";
> +    hash = "sha256-JYXtN3CW4qm/nnjGRvv3GxQ0x9O9wHtNYQLqHIYTTOA=";

Looks like this hash changed as a result of adding the submodule fetching.
