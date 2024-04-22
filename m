From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtklock: 2.1.0 -> 3.0.0; gtk-session-lock: init at 0.2.0
Date: Mon, 22 Apr 2024 15:55:22 +0000
Message-ID: <305361.rc1575000227@nixpkgs.nixlore.dev>
In-Reply-To: <305361.patch.fb5cd37b6cb0@nixpkgs.nixlore.dev>
References: <305361@nixpkgs.nixlore.dev> <305361.patch.fb5cd37b6cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305361#discussion_r1575000227
X-GitHub-Login: SuperSandro2000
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

Is this the same reasoning as above?
