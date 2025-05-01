From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 14:22:02 +0000
Message-ID: <374302.rc2070328279@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2070263204@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2070263204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070328279
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +  vala,
> +  vala-panel-appmenu,
> +  wrapGAppsHook3,
> +  xfce,
> +
> +  enableXfce ? false,
> +  enableBudgie ? false,
> +  enableValapanel ? false, # NOTE: requires https://github.com/rilian-la-te/vala-panel which is not packaged

This would require one to go to the source code (this file) and read it, instead right now it raises an error with then easily explainable on the first lines of the file.
