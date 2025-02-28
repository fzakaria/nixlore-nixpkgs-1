From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] r8125: 9.014.01 -> 9.015.00
Date: Fri, 28 Feb 2025 00:28:17 +0000
Message-ID: <385583.rc1974541723@nixpkgs.nixlore.dev>
In-Reply-To: <385583.patch.72fced4470a4@nixpkgs.nixlore.dev>
References: <385583@nixpkgs.nixlore.dev> <385583.patch.72fced4470a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385583#discussion_r1974541723
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -7,22 +7,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "r8125";
> -  # On update please verify (using `diff -r`) that the source matches the

You should probably keep the comments.

I was told to add a disclaimer when I contributed this package: https://github.com/NixOS/nixpkgs/pull/81835#discussion_r389370675
