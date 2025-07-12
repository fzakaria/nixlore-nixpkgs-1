From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update smtml and owi, remove unneeded deps for owi
Date: Sat, 12 Jul 2025 14:21:10 +0000
Message-ID: <423496.rc2202688598@nixpkgs.nixlore.dev>
In-Reply-To: <423496.rc2202684126@nixpkgs.nixlore.dev>
References: <423496@nixpkgs.nixlore.dev> <423496.rc2202684126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423496#discussion_r2202688598
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owi/package.nix b/pkgs/by-name/ow/owi/package.nix
> @@ -32,9 +32,9 @@ ocamlPackages.buildDunePackage rec {
>      llvmPackages.clang-unwrapped
>      # lld + llc isn't included in unwrapped, so we pull it in here
>      llvmPackages.bintools-unwrapped
> +    makeWrapper
>      rustc
>      zig
> -    makeWrapper

The program needs it to have rustc, zig, etc in its path
