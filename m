From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauno-monitor: init at 0.1.27
Date: Fri, 13 Jun 2025 18:06:11 +0000
Message-ID: <413985.rc2145712004@nixpkgs.nixlore.dev>
In-Reply-To: <413985.rc2145694920@nixpkgs.nixlore.dev>
References: <413985@nixpkgs.nixlore.dev> <413985.rc2145694920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413985#discussion_r2145712004
X-GitHub-Login: Cameo007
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

I just updated the commit message.
