From: "trzpiot" <trzpiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: mark broken for Darwin
Date: Wed, 24 Jan 2024 15:28:29 +0000
Message-ID: <283524.rc1465092072@nixpkgs.nixlore.dev>
In-Reply-To: <283524.rc1465086341@nixpkgs.nixlore.dev>
References: <283524@nixpkgs.nixlore.dev> <283524.rc1465086341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283524#discussion_r1465092072
X-GitHub-Login: trzpiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -32,7 +32,8 @@
>  , libbgcode
>  , heatshrink
>  , catch2
> -, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
> +, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
> +, systemd

Yeah, you're right. Autoformat on commit. :smile:
