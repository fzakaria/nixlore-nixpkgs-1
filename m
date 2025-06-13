From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauno-monitor: init at 0.1.27
Date: Fri, 13 Jun 2025 17:58:22 +0000
Message-ID: <413985.rc2145694920@nixpkgs.nixlore.dev>
In-Reply-To: <413985.patch.5fd857521c40@nixpkgs.nixlore.dev>
References: <413985@nixpkgs.nixlore.dev> <413985.patch.5fd857521c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413985#discussion_r2145694920
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tauno-monitor/package.nix b/pkgs/by-name/ta/tauno-monitor/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  desktop-file-utils,
> +  gobject-introspection,
> +  wrapGAppsHook4,
> +  libadwaita,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "tauno-monitor";
> +  version = "0.1.27";

You have 0.1.27 here, please fix the commit message which is still on 26. PR title already done.
