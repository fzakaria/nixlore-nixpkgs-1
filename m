From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Sun, 18 Aug 2024 21:29:19 +0000
Message-ID: <335625.rc1721063651@nixpkgs.nixlore.dev>
In-Reply-To: <335625.rc1721056445@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.rc1721056445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1721063651
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -0,0 +1,122 @@
> [...]
> +      This is useful for Wayland compositors like Hyprland, Sway, Wayfire,
> +      etc. that do not start these targets and services on their own.
> +
> +      If you are having trouble starting a service that depends on
> +      `graphical-session.target`, while using a WM, enabling this option
> +      might help.
> +
> +      Note: you must configure `waylandCompositors` suboptions as well

Sweet.

![image](https://github.com/user-attachments/assets/754e7a4c-434b-4966-930b-9970d6e41e17)
