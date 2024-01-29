From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fceux: update and adopt
Date: Mon, 29 Jan 2024 13:34:31 +0000
Message-ID: <282424.rc1469599891@nixpkgs.nixlore.dev>
In-Reply-To: <282424.patch.6719d952b5be@nixpkgs.nixlore.dev>
References: <282424@nixpkgs.nixlore.dev> <282424.patch.6719d952b5be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282424#discussion_r1469599891
X-GitHub-Login: SuperSandro2000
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

```suggestion
    maintainers = with lib.maintainers; [ AndersonTorres sbruder ];
```
that accounts is inactive
