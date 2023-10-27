From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grpc: 1.57.0 -> 1.59.1
Date: Fri, 27 Oct 2023 04:52:07 +0000
Message-ID: <263700.rc1374070278@nixpkgs.nixlore.dev>
In-Reply-To: <263700.patch.f13d7609cfa0@nixpkgs.nixlore.dev>
References: <263700@nixpkgs.nixlore.dev> <263700.patch.f13d7609cfa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263700#discussion_r1374070278
X-GitHub-Login: marsam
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

@lopsided98 there are conflicts with this patch. Would you mind updating it?
