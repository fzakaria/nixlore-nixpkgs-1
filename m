From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerogramme: mark as broken
Date: Sat, 02 Nov 2024 10:09:27 +0000
Message-ID: <352596.rc1826539712@nixpkgs.nixlore.dev>
In-Reply-To: <352596.rc1826041139@nixpkgs.nixlore.dev>
References: <352596@nixpkgs.nixlore.dev> <352596.rc1826041139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352596#discussion_r1826539712
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
> @@ -50,5 +50,6 @@ rustPlatform.buildRustPackage rec {
>      maintainers = with lib.maintainers; [ supinie ];
>      mainProgram = "aerogramme";
>      platforms = lib.platforms.linux;
> +    broken = true;

@Aleksanaa Done.
