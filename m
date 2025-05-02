From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.raylib: clean & fix
Date: Fri, 02 May 2025 09:32:41 +0000
Message-ID: <401338.c2846790468@nixpkgs.nixlore.dev>
In-Reply-To: <401338@nixpkgs.nixlore.dev>
References: <401338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401338#issuecomment-2846790468
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix-shell is failling on my side:
```
make: Leaving directory '/build/source/_build/default/src/c/vendor/raylib/src'
In file included from external/glfw/src/platform.h:62,
                 from external/glfw/src/internal.h:331,
                 from external/glfw/src/init.c:30,
                 from rglfw.c:61:
external/glfw/src/x11_platform.h:32:10: fatal error: X11/Xlib.h: No such file or directory
   32 | #include <X11/Xlib.h>
      |          ^~~~~~~~~~~~
compilation terminated.
```
