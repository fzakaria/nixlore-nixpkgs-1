From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 14:20:11 +0000
Message-ID: <374302.rc2070325952@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2070263204@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2070263204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070325952
X-GitHub-Login: dtomvan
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

I guess that makes sense, but what if you just commented it out? Because then the flag doesn't exist as far as nix is concerned, and can be added by uncommenting when `rilian-la-te/vala-panel` gets packaged?
