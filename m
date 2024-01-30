From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fceux: update and adopt
Date: Tue, 30 Jan 2024 10:25:33 +0000
Message-ID: <282424.rc1470965005@nixpkgs.nixlore.dev>
In-Reply-To: <282424.rc1469599891@nixpkgs.nixlore.dev>
References: <282424@nixpkgs.nixlore.dev> <282424.rc1469599891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282424#discussion_r1470965005
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/fceux/default.nix b/pkgs/applications/emulators/fceux/default.nix
> @@ -34,11 +34,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      homepage = "http://www.fceux.com/";
>      description = "A Nintendo Entertainment System (NES) Emulator";
> -    license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ sbruder scubed2 ];
> -    platforms = platforms.linux;
> +    changelog = "https://raw.githubusercontent.com/TASEmulators/fceux/${finalAttrs.src.rev}/changelog.txt";
> +    license = with lib.licenses; [ gpl2Plus ];
> +    maintainers = with lib.maintainers; [ AndersonTorres sbruder scubed2 ];

Solved
