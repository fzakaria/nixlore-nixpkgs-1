From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerogramme: mark as broken
Date: Fri, 01 Nov 2024 16:38:09 +0000
Message-ID: <352596.rc1826041139@nixpkgs.nixlore.dev>
In-Reply-To: <352596.patch.7c9109eb3ad7@nixpkgs.nixlore.dev>
References: <352596@nixpkgs.nixlore.dev> <352596.patch.7c9109eb3ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352596#discussion_r1826041139
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
> @@ -50,5 +50,6 @@ rustPlatform.buildRustPackage rec {
>      maintainers = with lib.maintainers; [ supinie ];
>      mainProgram = "aerogramme";
>      platforms = lib.platforms.linux;
> +    broken = true;

Reason, Reason, Reason
