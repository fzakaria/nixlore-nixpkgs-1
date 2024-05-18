From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftop: 0.4.2 -> 0.5.1
Date: Sat, 18 May 2024 22:58:40 +0000
Message-ID: <312682.rc1605908845@nixpkgs.nixlore.dev>
In-Reply-To: <312682.patch.050424e840d7@nixpkgs.nixlore.dev>
References: <312682@nixpkgs.nixlore.dev> <312682.patch.050424e840d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312682#discussion_r1605908845
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftop/package.nix b/pkgs/by-name/bp/bpftop/package.nix
> @@ -28,6 +31,7 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [
>      pkg-config
> +    clang

Does this specifically need clang? Or will `stdenv.cc` suffice? If it specifically needs clang, please put a comment why.
