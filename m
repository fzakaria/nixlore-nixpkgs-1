From: "rbraley" <rbraley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sun, 27 Oct 2024 02:27:01 +0000
Message-ID: <347222.c2439809286@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2439809286
X-GitHub-Login: rbraley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While my build is working I haven't gotten hardware accelerated graphics built in (also I just get the wayland logo instead of a proper icon for the app).

```
Projects/nixpkgs/result/bin/zen
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.448113) [GFX1-]: glxtest: libpci missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.448113) |[1][GFX1-]: glxtest: libEGL missing (t=0.449113) [GFX1-]: glxtest: libEGL missing
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.448113) |[1][GFX1-]: glxtest: libEGL missing (t=0.449113) |[2][GFX1-]: glxtest: EGL test failed (t=0.449113) [GFX1-]: glxtest: EGL test failed
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libpci missing (t=0.448113) |[1][GFX1-]: glxtest: libEGL missing (t=0.449113) |[2][GFX1-]: glxtest: EGL test failed (t=0.449113) |[3][GFX1-]: No GPUs detected via PCI
 (t=0.449113) [GFX1-]: No GPUs detected via PCI
```
