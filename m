From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papers: 47.3 -> 48.2
Date: Tue, 13 May 2025 15:34:14 +0000
Message-ID: <406739.rc2087121662@nixpkgs.nixlore.dev>
In-Reply-To: <406739.rc2086721995@nixpkgs.nixlore.dev>
References: <406739@nixpkgs.nixlore.dev> <406739.rc2086721995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406739#discussion_r2087121662
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -85,12 +85,15 @@ stdenv.mkDerivation (finalAttrs: {
>        gdk-pixbuf
>        glib
>        gtk4
> +      gtksourceview5

yeah I had noticed, I will add this as a fix.
