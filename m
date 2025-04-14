From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK32, python3Packages.wxpython: update to libsoup_3
Date: Mon, 14 Apr 2025 13:48:46 +0000
Message-ID: <398405.rc2042184925@nixpkgs.nixlore.dev>
In-Reply-To: <398405.rc2042126280@nixpkgs.nixlore.dev>
References: <398405@nixpkgs.nixlore.dev> <398405.rc2042126280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398405#discussion_r2042184925
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -47,14 +47,6 @@ let
>      pname = "wxwidgets-prusa3d-patched";
>      version = "3.2.0";
>      configureFlags = old.configureFlags ++ [ "--disable-glcanvasegl" ];

Presumably Fedora and co aren't building it that way.
