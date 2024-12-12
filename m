From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-color-monitor: init 0.8.2
Date: Thu, 12 Dec 2024 17:30:42 +0000
Message-ID: <361501.rc1882598874@nixpkgs.nixlore.dev>
In-Reply-To: <361501.patch.f831bafd7313@nixpkgs.nixlore.dev>
References: <361501@nixpkgs.nixlore.dev> <361501.patch.f831bafd7313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361501#discussion_r1882598874
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
> @@ -0,0 +1,33 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Color Monitor plugin for OBS Studio";
> +    homepage = "https://github.com/norihiro/obs-color-monitor";
> +    license = licenses.gpl2Only;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ];

We don't allow new orphaned packages in Nixpkgs anymore
