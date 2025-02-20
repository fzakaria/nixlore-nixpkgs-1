From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Thu, 20 Feb 2025 10:34:56 +0000
Message-ID: <375929.rc1963306381@nixpkgs.nixlore.dev>
In-Reply-To: <375929.patch.025dd66b8724@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.patch.025dd66b8724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1963306381
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "Console font and keymap setup program";
> +    homepage = "https://salsa.debian.org/installer-team/console-setup";
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [ ners ];
> +  };

Is there one "main" executable between `ckbcomp`, and `setupcon`?
