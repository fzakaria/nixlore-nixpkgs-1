From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xdot: 1.3 -> 1.4
Date: Fri, 09 Aug 2024 12:21:50 +0000
Message-ID: <329455.rc1711365457@nixpkgs.nixlore.dev>
In-Reply-To: <329455.patch.a19c1f8a60ee@nixpkgs.nixlore.dev>
References: <329455@nixpkgs.nixlore.dev> <329455.patch.a19c1f8a60ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329455#discussion_r1711365457
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xdot/default.nix b/pkgs/development/python-modules/xdot/default.nix
> @@ -10,29 +10,34 @@
> [...]
>    nativeBuildInputs = [
>      gobject-introspection
>      wrapGAppsHook3
> -  ];
> -  propagatedBuildInputs = [
> -    pygobject3
>      graphviz
>      gtk3

@widlarizer indeed you almost resolved @dotlambda 's request to not propagate these, but these also shouldn't be in `nativeBuildInputs`, but rather in `buildInputs`. Could you please do that? Other then that it looks good to me.
