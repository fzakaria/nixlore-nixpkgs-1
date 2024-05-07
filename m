From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: reorganize files
Date: Tue, 07 May 2024 07:17:14 +0000
Message-ID: <309605.rc1591929508@nixpkgs.nixlore.dev>
In-Reply-To: <309605.rc1591550933@nixpkgs.nixlore.dev>
References: <309605@nixpkgs.nixlore.dev> <309605.rc1591550933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309605#discussion_r1591929508
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -46,15 +47,16 @@
>  , fetchpatch
>  }:
>  
> -lib.makeScope pkgs.newScope (self: with self; {
> +lib.makeScope pkgs.newScope (self: with self; let

That's fixed too, I think.
