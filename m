From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uwsm: init
Date: Sun, 18 Aug 2024 15:31:31 +0000
Message-ID: <335625.rc1721003926@nixpkgs.nixlore.dev>
In-Reply-To: <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
References: <335625@nixpkgs.nixlore.dev> <335625.patch.93343775bd2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335625#discussion_r1721003926
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/uwsm.nix b/nixos/modules/programs/wayland/uwsm.nix
> @@ -0,0 +1,117 @@
> [...]
> +        inherit name;
> +        inherit (value) compositorPrettyName compositorComment compositorBinPath;
> +      }
> +    ) cfg.waylandCompositors;
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [
> +    kai-tub

Thank you very much for including me :heart: 
Though, I have definitely dropped the ball in the last few weeks.
Feel free to remove me, as you have definitely pushed this forward while I have been less active :+1:
