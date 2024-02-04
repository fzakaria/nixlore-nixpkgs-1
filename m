From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: unstable-2023-10-01 -> 1.32.2
Date: Sun, 04 Feb 2024 04:16:17 +0000
Message-ID: <286163.rc1477174344@nixpkgs.nixlore.dev>
In-Reply-To: <286163.patch.7d79fa0a1788@nixpkgs.nixlore.dev>
References: <286163@nixpkgs.nixlore.dev> <286163.patch.7d79fa0a1788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286163#discussion_r1477174344
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -1,7 +1,7 @@
>  { lib
>  , stdenv
>  , cmake
> -, llvm
> +, llvm_17

should this be changed in all-packages.nix as per https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults ?
