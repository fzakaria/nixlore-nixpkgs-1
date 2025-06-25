From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: 2121.2 -> 2122
Date: Wed, 25 Jun 2025 22:21:55 +0000
Message-ID: <417292.rc2167739767@nixpkgs.nixlore.dev>
In-Reply-To: <417292.rc2167730106@nixpkgs.nixlore.dev>
References: <417292@nixpkgs.nixlore.dev> <417292.rc2167730106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417292#discussion_r2167739767
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -142,6 +143,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (cmakeBool "ENABLE_QT_TRANSLATION" enableQtTranslations)
>      (cmakeBool "ENABLE_CUBEB" enableCubeb)
>      (cmakeBool "USE_DISCORD_PRESENCE" useDiscordRichPresence)
> +    (cmakeBool "ENABLE_SSE42" enableSSE42)

@ju1m does this cause any problems with cross-compilation?
