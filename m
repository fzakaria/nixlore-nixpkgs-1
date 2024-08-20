From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Games Launcher: 2.14.1 -> 2.15.1
Date: Tue, 20 Aug 2024 09:27:44 +0000
Message-ID: <335737.rc1722997458@nixpkgs.nixlore.dev>
In-Reply-To: <335737.patch.a7c9a1c05a28@nixpkgs.nixlore.dev>
References: <335737@nixpkgs.nixlore.dev> <335737.patch.a7c9a1c05a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335737#discussion_r1722997458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -119,7 +100,11 @@ in stdenv.mkDerivation rec {
>      changelog = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases";
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ aidalgol ];
> -    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
> +    # Heroic may work on nix-darwin, but it needs a dedicated maintainer for the platform.

Did this regress with this update? If so fine for me. If it theoretically could still work and you just didn't test it, please keep the platform here.
