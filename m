From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: move out of xserver
Date: Mon, 29 Jul 2024 11:00:46 +0000
Message-ID: <304902.c2255627675@nixpkgs.nixlore.dev>
In-Reply-To: <304902@nixpkgs.nixlore.dev>
References: <304902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304902#issuecomment-2255627675
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. libinput can only be configured by configuring the compositor on Wayland:

https://wayland.freedesktop.org/libinput/doc/latest/configuration.html#configuration-options

Hence why I think the should have remained in `xserver` and we should only move out the udev option.
