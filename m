From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 01 May 2025 13:51:58 +0000
Message-ID: <374302.rc2070293715@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2070263204@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2070263204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2070293715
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

One may be very confused why the feature is in the upstream, but not available in nixpkgs. This makes it clear, if someone would want valapanel feature from this package, but couldn't find anything about it in this file
