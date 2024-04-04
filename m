From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: fixing cross compiling
Date: Thu, 04 Apr 2024 17:36:47 +0000
Message-ID: <301598.rc1552138517@nixpkgs.nixlore.dev>
In-Reply-To: <301598.rc1552124754@nixpkgs.nixlore.dev>
References: <301598@nixpkgs.nixlore.dev> <301598.rc1552124754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301598#discussion_r1552138517
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bootloaders/refind/default.nix b/pkgs/tools/bootloaders/refind/default.nix
> @@ -5,7 +5,6 @@
>  , nixosTests
>  , efibootmgr
>  , openssl
> -, sbsigntool

fixed!
