From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-monitor-config: init at 0-unstable-2023-09-26
Date: Thu, 23 May 2024 15:08:43 +0000
Message-ID: <313993.rc1611874844@nixpkgs.nixlore.dev>
In-Reply-To: <313993@nixpkgs.nixlore.dev>
References: <313993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313993#discussion_r1611874844
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/misc/gnome-monitor-config/default.nix b/pkgs/desktops/gnome/misc/gnome-monitor-config/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A program to help manage Gnome monitor configuration";
> +    homepage = "https://github.com/jadahl/gnome-monitor-config";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ ];

Missing maintainer.
