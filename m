From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conduktor: 2.15.1 -> 2.24.9
Date: Mon, 28 Apr 2025 05:36:42 +0000
Message-ID: <400188.rc2062917017@nixpkgs.nixlore.dev>
In-Reply-To: <400188.patch.08c47b7dec8e@nixpkgs.nixlore.dev>
References: <400188@nixpkgs.nixlore.dev> <400188.patch.08c47b7dec8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400188#discussion_r2062917017
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conduktor/package.nix b/pkgs/by-name/co/conduktor/package.nix
> @@ -1,21 +1,31 @@
> [...]
> +  openjfx17,
> +  gtk3,
> +  glib,
> +  pango,
> +  cairo,
> +  gdk-pixbuf,
> +  xorg,
>    makeWrapper,

How about using `makeBinaryWrapper`?
