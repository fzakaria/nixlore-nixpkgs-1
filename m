From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp: fix QR code scanning
Date: Wed, 11 Jun 2025 03:10:47 +0000
Message-ID: <415533.rc2139110080@nixpkgs.nixlore.dev>
In-Reply-To: <415533.rc2139095786@nixpkgs.nixlore.dev>
References: <415533@nixpkgs.nixlore.dev> <415533.rc2139095786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415533#discussion_r2139110080
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp/package.nix b/pkgs/by-name/wa/warp/package.nix
> @@ -17,6 +17,7 @@
>    gtk4,
>    libadwaita,
>    zbar,
> +  libcamera,

> I tried adding it, and it works.

I also tried, but it became worse. Even the loading animation is not displayed.
