From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Mon, 04 Dec 2023 21:07:49 +0000
Message-ID: <271586.rc1414502310@nixpkgs.nixlore.dev>
In-Reply-To: <271586.patch.9be98b971215@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev> <271586.patch.9be98b971215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#discussion_r1414502310
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbus/default.nix b/pkgs/development/python-modules/dbus/default.nix
> @@ -1,46 +1,85 @@
> [...]
> +, setuptools
> +
> +# native dependencies
> +, dbus
> +, dbus-glib
> +
> +# tests
> +, pygobject3

unused
