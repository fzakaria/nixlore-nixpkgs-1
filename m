From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update smtml and owi, remove unneeded deps for owi
Date: Sat, 12 Jul 2025 14:35:04 +0000
Message-ID: <423496.rc2202697078@nixpkgs.nixlore.dev>
In-Reply-To: <423496.rc2202684126@nixpkgs.nixlore.dev>
References: <423496@nixpkgs.nixlore.dev> <423496.rc2202684126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423496#discussion_r2202697078
X-GitHub-Login: Prince213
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

I mean we can move it back.
