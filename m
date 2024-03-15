From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ffmpeg: make version a regular parameter and use callPackage pattern
Date: Fri, 15 Mar 2024 09:22:56 +0000
Message-ID: <295691.rc1525978992@nixpkgs.nixlore.dev>
In-Reply-To: <295691.rc1523833112@nixpkgs.nixlore.dev>
References: <295691@nixpkgs.nixlore.dev> <295691.rc1523833112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295691#discussion_r1525978992
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jellyfin-ffmpeg/default.nix b/pkgs/development/libraries/jellyfin-ffmpeg/default.nix
> @@ -3,17 +3,25 @@
> [...]
>      repo = "jellyfin-ffmpeg";
>      rev = "v${version}";
>      hash = "sha256-UINiXO61nB/AL0HJJy7G7emujakk/mQv81aUioyJz0Y=";
>    };
>  
> +  # Enabled despite the lower ABI
> +  withHarfbuzz = true;
> +  withAribcaption = true;

The jellyfin-ffmpeg maintainers should get pinged now; please weigh in.
