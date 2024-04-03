From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages_5.mivisionx: fix build
Date: Wed, 03 Apr 2024 12:01:08 +0000
Message-ID: <300257.rc1549593024@nixpkgs.nixlore.dev>
In-Reply-To: <300257.rc1549577917@nixpkgs.nixlore.dev>
References: <300257@nixpkgs.nixlore.dev> <300257.rc1549577917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300257#discussion_r1549593024
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/5/default.nix b/pkgs/development/rocm-modules/5/default.nix
> @@ -318,6 +318,8 @@ in rec {
>          rev = "640d7ee1917fcd3b6a5271aa6cf4576bccc7c5fb";
>          sha256 = "sha256-T52whJ7nZi8jerJaZtYInC2YDN0QM+9tUDqiNr6IsNY=";
>        };
> +
> +      patches = [ ./0001-Compile-transupp.c-as-part-of-the-library.patch ];

I am actually overwriting the old patches on purpose. I mention that in the commit message: https://github.com/NixOS/nixpkgs/pull/300257/commits/b3b12703803b2b0de008f291b245e7e5051ae6d5

Should I also mention it in a comment?
