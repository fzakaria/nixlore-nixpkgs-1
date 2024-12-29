From: "globule655" <globule655@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Sun, 29 Dec 2024 14:36:56 +0000
Message-ID: <368924.rc1899143117@nixpkgs.nixlore.dev>
In-Reply-To: <368924.rc1899125259@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev> <368924.rc1899125259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#discussion_r1899143117
X-GitHub-Login: globule655
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/default.nix b/pkgs/applications/video/obs-studio/plugins/distroav/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Network A/V plugin for OBS Studio (formerly obs-ndi)";
> +    homepage = "https://github.com/DistroAV/DistroAV";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ globule655 ];
> +    platforms = platforms.linux;
> +    hydraPlatforms = ndi-6.meta.hydraPlatforms;

OK thanks for the explanation. It was there on the template I used and didn't really know what it was about so I left it there. Removed now
