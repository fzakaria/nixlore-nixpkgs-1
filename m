From: "TheK0tYaRa" <TheK0tYaRa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to display and/or start on unstable.hyprland or possibly through xwayland specifically
Date: Fri, 23 Feb 2024 04:32:14 +0000
Message-ID: <290752.c1960719150@nixpkgs.nixlore.dev>
In-Reply-To: <290752@nixpkgs.nixlore.dev>
References: <290752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290752#issuecomment-1960719150
X-GitHub-Login: TheK0tYaRa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Settings are openable when the steam is see-through so disabling the web-based acceleration helps.
```
$ inxi -G
Graphics:  Device-1: Advanced Micro Devices [AMD/ATI] Navi 10 [Radeon RX 5600 OEM/5600 XT / 5700/5700 XT] driver: amdgpu 
           v: kernel 
           Display: wayland server: X.Org 23.2.4 driver: loaded: amdgpu note: n/a (using device driver) 
           resolution: 1920x1080~60Hz 
           OpenGL: renderer: llvmpipe (LLVM 16.0.6 256 bits) v: 4.5 Mesa 23.1.9
           ```
