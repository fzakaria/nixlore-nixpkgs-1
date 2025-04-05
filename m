From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi.packages.bluetooth-manager: init at 1.0.4
Date: Sat, 05 Apr 2025 19:55:29 +0000
Message-ID: <395876.rc2029957493@nixpkgs.nixlore.dev>
In-Reply-To: <395876.patch.73094d81b991@nixpkgs.nixlore.dev>
References: <395876@nixpkgs.nixlore.dev> <395876.patch.73094d81b991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395876#discussion_r2029957493
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix b/pkgs/applications/video/kodi/addons/bluetooth-manager/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    pulseaudioFull
> +  ];
> +
> +  meta = with lib; {
> +    description = "Addon that allows to manage bluetooth devices from within a Linux based Kodi.";
> +    platforms = platforms.all;
> +    maintainers = teams.kodi.members;
> +  };

Needs `meta.license`
