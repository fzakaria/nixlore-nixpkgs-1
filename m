From: "SergioRibera" <SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Sat, 29 Jun 2024 05:20:25 +0000
Message-ID: <320146.rc1659601207@nixpkgs.nixlore.dev>
In-Reply-To: <320146.rc1659529340@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.rc1659529340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1659601207
X-GitHub-Login: SergioRibera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    libxkbcommon.dev
> +    wayland
> +    xorg.libxcb
> +    xorg.libX11
> +  ];
> +
> +  runtimeDependencies = [
> +    noto-fonts-color-emoji

@Aleksanaa I'm moved `autoPatchelfHook` as runtime dependency, thanks for the suggestion
