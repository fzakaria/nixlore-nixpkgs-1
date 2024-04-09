From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_9: remove due to age
Date: Tue, 09 Apr 2024 16:44:35 +0000
Message-ID: <302750.rc1557987954@nixpkgs.nixlore.dev>
In-Reply-To: <302750.patch.b1ef46706f5f@nixpkgs.nixlore.dev>
References: <302750@nixpkgs.nixlore.dev> <302750.patch.b1ef46706f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302750#discussion_r1557987954
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -199,7 +199,7 @@ mapAliases ({
>    clang6Stdenv = throw "clang6Stdenv has been removed from nixpkgs"; # Added 2024-01-08
>    clang7Stdenv = throw "clang7Stdenv has been removed from nixpkgs"; # Added 2023-11-19
>    clang8Stdenv = throw "clang8Stdenv has been removed from nixpkgs"; # Added 2024-01-24
> -  clang9Stdenv = lowPrio llvmPackages_9.stdenv;
> +  clang9Stdenv = throw "clang9Stdenv has been remvoed from nixpkgs"; # Added 2024-04-08

typo here
