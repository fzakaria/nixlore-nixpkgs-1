From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Minor LLVM improvements
Date: Thu, 08 Aug 2024 17:44:50 +0000
Message-ID: <333146.rc1710000160@nixpkgs.nixlore.dev>
In-Reply-To: <333146.patch.f0c83432dbb6@nixpkgs.nixlore.dev>
References: <333146@nixpkgs.nixlore.dev> <333146.patch.f0c83432dbb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333146#discussion_r1710000160
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
> @@ -7,6 +7,7 @@
>    stdenv,
>    gcc12Stdenv,
>    pkgs,
> +  recurseIntoAttrs,

You can also reference this as [lib.recurseIntoAttrs](https://noogle.dev/f/lib/recurseIntoAttrs).
