From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyopengltk: init at 0.0.4
Date: Thu, 22 Aug 2024 09:45:44 +0000
Message-ID: <336360.rc1726727429@nixpkgs.nixlore.dev>
In-Reply-To: <336360.patch.9816ee4d4b43@nixpkgs.nixlore.dev>
References: <336360@nixpkgs.nixlore.dev> <336360.patch.9816ee4d4b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336360#discussion_r1726727429
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopengltk/default.nix b/pkgs/development/python-modules/pyopengltk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cube = writers.writePython3 "cube" {
> +      libraries = [ pyopengltk ];
> +      doCheck = false;
> +    } (builtins.readFile "${src}/examples/cube.py");
> +  };
> +
> +  meta = {
> +    description = "OpenGL frame for Python/Tkinter via ctypes and pyopengl";

Please add `meta.homepage`.
