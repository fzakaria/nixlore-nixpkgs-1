From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grpc: 1.57.0 -> 1.59.1
Date: Sat, 28 Oct 2023 04:14:08 +0000
Message-ID: <263700.rc1375161844@nixpkgs.nixlore.dev>
In-Reply-To: <263700.rc1374070278@nixpkgs.nixlore.dev>
References: <263700@nixpkgs.nixlore.dev> <263700.rc1374070278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263700#discussion_r1375161844
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -21,33 +21,18 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
> -  patches = [
> -    (fetchpatch {
> -      # armv6l support, https://github.com/grpc/grpc/pull/21341
> -      name = "grpc-link-libatomic.patch";
> -      url = "https://github.com/lopsided98/grpc/commit/164f55260262c816e19cd2c41b564486097d62fe.patch";

https://github.com/lopsided98/grpc/commit/a9b917666234f5665c347123d699055d8c2537b2
