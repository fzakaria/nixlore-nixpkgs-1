From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsonic: init at 0-unstable-2024-02-02
Date: Wed, 01 May 2024 12:30:44 +0000
Message-ID: <306114.rc1586248270@nixpkgs.nixlore.dev>
In-Reply-To: <306114.patch.d88ebb821300@nixpkgs.nixlore.dev>
References: <306114@nixpkgs.nixlore.dev> <306114.patch.d88ebb821300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306114#discussion_r1586248270
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termsonic/package.nix b/pkgs/by-name/te/termsonic/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ alsa-lib ];
> +  strictDeps = true;
> +  meta = with lib; {
> +    homepage = "https://git.sixfoisneuf.fr/termsonic";
> +    description = "A Subsonic client running in your terminal";
> +    license = licenses.gpl3Plus;
> +    platforms = with platforms; [

This is a list of list! Use `platforms.unix` instead.
