From: "mora-unie-youer" <mora-unie-youer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium applications have EGL errors and graphical glitches when using Ozone Wayland
Date: Sat, 24 Aug 2024 08:12:12 +0000
Message-ID: <334175.c2308184470@nixpkgs.nixlore.dev>
In-Reply-To: <334175@nixpkgs.nixlore.dev>
References: <334175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334175#issuecomment-2308184470
X-GitHub-Login: mora-unie-youer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only difference I can see from other systems (ArchLinux, NixOS installation media) from my setup, is that GPUs are ordered differently in `/dev/dri`.

In Arch I had:
- `/dev/dri/renderD128` -> Intel Arc
- `/dev/dri/renderD129` -> RX 5700 XT
- `/dev/dri/renderD130` -> Ryzen 5700G

In my NixOS setup I have:
- `/dev/dri/renderD128` -> RX 5700 XT
- `/dev/dri/renderD129` -> Intel Arc
- `/dev/dri/renderD130` -> Ryzen 5700G
