From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ayugram-desktop: init at 4.16.8
Date: Wed, 01 May 2024 08:14:38 +0000
Message-ID: <307584.rc1586006012@nixpkgs.nixlore.dev>
In-Reply-To: <307584.patch.9df471e7703c@nixpkgs.nixlore.dev>
References: <307584@nixpkgs.nixlore.dev> <307584.patch.9df471e7703c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307584#discussion_r1586006012
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    meta = {
> +      description = "AyuGram Desktop messaging app";
> +      longDescription = "A desktop Telegram client with great customization and Ghost mode.";
> +      license = lib.licenses.gpl3Only;
> +      platforms = lib.platforms.all;
> +      homepage = "https://t.me/ayugram1338";
> +      changelog = "https://github.com/AyuGram/AyuGramDesktop/releases/tag/v${finalAttrs.version}";

```suggestion
      changelog = "https://github.com/AyuGram/AyuGramDesktop/blob/v${finalAttrs.version}/changelog.txt";
```
