From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] r8125: 9.014.01 -> 9.015.00
Date: Fri, 28 Feb 2025 00:40:32 +0000
Message-ID: <385583.rc1974552835@nixpkgs.nixlore.dev>
In-Reply-To: <385583.rc1974541723@nixpkgs.nixlore.dev>
References: <385583@nixpkgs.nixlore.dev> <385583.rc1974541723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385583#discussion_r1974552835
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/r8125/default.nix b/pkgs/os-specific/linux/r8125/default.nix
> @@ -7,22 +7,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "r8125";
> -  # On update please verify (using `diff -r`) that the source matches the

I changed the old url
