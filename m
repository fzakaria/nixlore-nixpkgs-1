From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 14:46:39 +0000
Message-ID: <374302.rc2070359287@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2070263204@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2070263204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070359287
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

My reasoning here would be: how would one know about the override option if they haven't read the file? But I think our opinions differ so little that I'd write this one off as bikeshedding (sorry for the inconvenience). I see you addressed my other comments, so I'll just approve you here.
