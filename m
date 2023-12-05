From: "datMaffin" <datMaffin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard issues since upgrading to 23.11
Date: Tue, 05 Dec 2023 18:47:46 +0000
Message-ID: <271866.c1841415956@nixpkgs.nixlore.dev>
In-Reply-To: <271866@nixpkgs.nixlore.dev>
References: <271866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271866#issuecomment-1841415956
X-GitHub-Login: datMaffin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried updating a different NixOS install. (that install was basically completely fresh).
With 23.05 the keybinding worked perfectly, and after upgrading to 23.11, I saw the same issue.

Rolling back to 23.05 again, and the keybinding works perfectly again.

That machine is running KDE Plasma Wayland.

So I do think everyone can reproduce the issue:
If you run KDE wayland, and never changed your keyboard config in the settings menu, you can just paste in my config. The `services.xserver.layout` is used by default on KDE Plasma Wayland.
It's intended for a german keyboard layout, and if you press "<", the keys "jkui78" should print"{}<>[]".
