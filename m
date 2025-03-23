From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsv: 0.3.8-alpha -> 0.4.4-alpha
Date: Sun, 23 Mar 2025 19:43:36 +0000
Message-ID: <392490.rc2009210340@nixpkgs.nixlore.dev>
In-Reply-To: <392490.patch.8d27ef5bf686@nixpkgs.nixlore.dev>
References: <392490@nixpkgs.nixlore.dev> <392490.patch.8d27ef5bf686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392490#discussion_r2009210340
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsv/package.nix b/pkgs/by-name/zs/zsv/package.nix
> @@ -8,13 +8,13 @@
>  
>  stdenv.mkDerivation rec {

while you're refactoring switching to finalAttrs would be good
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
