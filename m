From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Fri, 05 Apr 2024 13:20:00 +0000
Message-ID: <298048.rc1553623378@nixpkgs.nixlore.dev>
In-Reply-To: <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.patch.9dcf51fae3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1553623378
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  llvmPackages
> +, mtools
> +, nasm
> +}:
> +
> +let
> +  version = "7.1.0";
> +in

If people weren't allergic to `rec { }` this `let ... in` could be dropped.
