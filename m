From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] projectm: 3.1.12 -> 4.1.2 (split into libprojectm and projectm-sdl-cpp)
Date: Sun, 23 Feb 2025 09:11:30 +0000
Message-ID: <355064.rc1966718756@nixpkgs.nixlore.dev>
In-Reply-To: <355064.patch.911ba28adb7b@nixpkgs.nixlore.dev>
References: <355064@nixpkgs.nixlore.dev> <355064.patch.911ba28adb7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355064#discussion_r1966718756
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1117,6 +1117,7 @@ mapAliases {
>    poac = cabinpkg; # Added 2025-01-22
>    poretools = throw "poretools has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-03
>    powerdns = pdns; # Added 2022-03-28
> +  projectm = throw "Since version 4, 'projectm' has been split into 'libprojectm' (the library) and 'projectm-sdl' (the SDL2 frontend). ProjectM 3 has been moved to 'projectm_3'"; # Added 2024-11-10

```suggestion
  projectm = throw "Since version 4, 'projectm' has been split into 'libprojectm' (the library) and 'projectm-sdl-cpp' (the SDL2 frontend). ProjectM 3 has been moved to 'projectm_3'"; # Added 2024-11-10
```
