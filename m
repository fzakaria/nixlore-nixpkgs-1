From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtklock: 2.1.0 -> 3.0.0; gtk-session-lock: init at 0.2.0
Date: Mon, 22 Apr 2024 16:30:55 +0000
Message-ID: <305361.rc1575048296@nixpkgs.nixlore.dev>
In-Reply-To: <305361.rc1575000227@nixpkgs.nixlore.dev>
References: <305361@nixpkgs.nixlore.dev> <305361.rc1575000227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305361#discussion_r1575048296
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/gtklock/default.nix b/pkgs/tools/wayland/gtklock/default.nix
> @@ -51,8 +49,8 @@ stdenv.mkDerivation rec {
>        Important note: for gtklock to work you need to set "security.pam.services.gtklock = {};" manually.
>      ''; # Following  nixpkgs/pkgs/applications/window-managers/sway/lock.nix
>      homepage = "https://github.com/jovanlanik/gtklock";
> -    license = licenses.gpl3;
> -    maintainers = with maintainers; [ dit7ya ];
> +    license = licenses.gpl3Only;

The license is mentioned as `GPLv3` without approving above versions, see https://github.com/jovanlanik/gtklock/blob/48001a2ca5553edf5a2f3390866d37fbc4b95067/meson.build#L7
