From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Sun, 18 Aug 2024 15:27:49 +0000
Message-ID: <335625.rc1721003309@nixpkgs.nixlore.dev>
In-Reply-To: <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1721003309
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -0,0 +1,117 @@
> [...]
> +              # name,
> +              # Name, Comment (for desktop entry)
> +              # Compositor-Package -> The main binary could be extracted from getExe
> +              # which would then be used in `Exec` of desktop entry
> +              compositorPrettyName = lib.mkOption {
> +                type = lib.types.str;
> +                description = "The full name of the desktop entry file.";
> +                example = "ExampleWaylandCompositor";

I personally would favor a "real" example, like Hyprland/Sway just to improve clarity.
Though I do not have a strong opinion here.
