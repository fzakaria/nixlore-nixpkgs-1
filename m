From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzmenu: init at 0.2.1
Date: Tue, 10 Jun 2025 11:55:50 +0000
Message-ID: <415411.rc2137691719@nixpkgs.nixlore.dev>
In-Reply-To: <415411.rc2137060754@nixpkgs.nixlore.dev>
References: <415411@nixpkgs.nixlore.dev> <415411.rc2137060754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415411#discussion_r2137691719
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bz/bzmenu/package.nix b/pkgs/by-name/bz/bzmenu/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    longDescription = ''
> +      Use `bzmenu --launcher <launcher command>`
> +      Supported launchers are: `dmenu`, `fuzzel`, `rofi`, `walker` and `custom` with `stdin`
> +      for details refer to https://github.com/e-tho/bzmenu/blob/main/README.md#usage
> +    '';
> +    mainProgram = "bzmenu";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl3Plus;

Regarding this license request, I would like to forward this question to @e-tho to specify which one they prefer.
On the iwmenu package the change from `gpl3` to `gpl3Plus` was requested, so my assumption was, that the maintainer would not change their preferred licensing model from one sibling repo to the other.
