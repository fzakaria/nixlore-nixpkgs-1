From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/93] libretro: refactor infrastructure
Date: Wed, 20 Nov 2024 21:27:38 +0000
Message-ID: <357228.rc1851002611@nixpkgs.nixlore.dev>
In-Reply-To: <357228.rc1850952180@nixpkgs.nixlore.dev>
References: <357228@nixpkgs.nixlore.dev> <357228.rc1850952180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357228#discussion_r1851002611
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/dosbox.nix b/pkgs/applications/emulators/libretro/cores/dosbox.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "libretro";
> +    repo = "dosbox-libretro";
> +    rev = "b7b24262c282c0caef2368c87323ff8c381b3102";
> +    hash = "sha256-PG2eElenlEpu0U/NIh53p0uLqewnEdaq6Aoak5E1P3I=";
> +  };
> +
> +  CXXFLAGS = "-std=gnu++11";

Also changed in `play`.
