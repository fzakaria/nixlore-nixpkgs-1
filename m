From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Mon, 03 Jun 2024 19:00:28 +0000
Message-ID: <315205.rc1624915264@nixpkgs.nixlore.dev>
In-Reply-To: <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev> <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#discussion_r1624915264
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
> @@ -2,11 +2,13 @@
> [...]
>  , dbus
>  , freetype
>  , glfw
> +, wayland
> +, libxkbcommon
>  , hicolor-icon-theme
>  , pkg-config
>  , tbb

```suggestion
, capstone_4
, darwin
, dbus
, freetype
, glfw
, hicolor-icon-theme
, libxkbcommon
, pkg-config
, tbb
, wayland
```
