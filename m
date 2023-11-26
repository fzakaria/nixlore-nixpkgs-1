From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: superTuxKart: `irr_driver: Couldn't initialise irrlicht device`
Date: Sun, 26 Nov 2023 12:29:53 +0000
Message-ID: <269959.c1826771336@nixpkgs.nixlore.dev>
In-Reply-To: <269959@nixpkgs.nixlore.dev>
References: <269959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269959#issuecomment-1826771336
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on NixOS.

```
[info   ] [IrrDriver Logger]: ..:: Antarctica Rendering Engine 2.0 ::..
[info   ] [IrrDriver Logger]: SDL Version 2.26.5
[info   ] [IrrDriver Logger]: Using renderer: OpenGL 4.6
```

You're on non-NixOS, and the game is trying to use OpenGL, so likely https://github.com/NixOS/nixpkgs/issues/9415. Please check if https://nixos.org/manual/nixpkgs/unstable/#sec-opengl or https://github.com/guibou/nixGL fixes it.
