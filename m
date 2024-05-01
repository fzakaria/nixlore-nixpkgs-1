From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ayugram-desktop: init at 4.16.8
Date: Wed, 01 May 2024 12:20:14 +0000
Message-ID: <307584.rc1586242190@nixpkgs.nixlore.dev>
In-Reply-To: <307584.rc1586003793@nixpkgs.nixlore.dev>
References: <307584@nixpkgs.nixlore.dev> <307584.rc1586003793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307584#discussion_r1586242190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    '';
> +
> +    meta = {
> +      description = "AyuGram Desktop messaging app";
> +      longDescription = "A desktop Telegram client with great customization and Ghost mode.";
> +      license = lib.licenses.gpl3Only;
> +      platforms = lib.platforms.all;
> +      homepage = "https://t.me/ayugram1338";

I added the requested change, but could you please elaborate why you suggested link to GitHub repository? The “about” description in GH uses the original link. 
![image](https://github.com/NixOS/nixpkgs/assets/70033218/5ccee05d-e75d-47ac-8c86-ce176a855bac)
The other options are:
* [`ayugram.one`](https://ayugram.one) — currently redirects to [AyuGram organization on GitHub](https://github.com/AyuGram)
* [`docs.ayugram.one`](https://docs.ayugram.one)
* [`ayugram1338.t.me`](https://ayugram1338.t.me) — just another way to write [`t.me/ayugram1338`](https://t.me/ayugram1338)
