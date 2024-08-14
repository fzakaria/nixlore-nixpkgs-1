From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-melt: fix build for rust 1.80
Date: Wed, 14 Aug 2024 07:46:05 +0000
Message-ID: <334556.rc1716458866@nixpkgs.nixlore.dev>
In-Reply-To: <334556.patch.1d28ed3c3ad3@nixpkgs.nixlore.dev>
References: <334556@nixpkgs.nixlore.dev> <334556.patch.1d28ed3c3ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334556#discussion_r1716458866
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-melt/default.nix b/pkgs/tools/nix/nix-melt/default.nix
> @@ -1,5 +1,6 @@
>  { lib
>  , rustPlatform
> +, fetchpatch2

This line can be dropped.
