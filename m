From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot is broken on wlroots-based compositors because USE_WAYLAND_GRIM is not set.
Date: Sat, 02 Mar 2024 02:52:11 +0000
Message-ID: <292700.c1974231445@nixpkgs.nixlore.dev>
In-Reply-To: <292700@nixpkgs.nixlore.dev>
References: <292700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292700#issuecomment-1974231445
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flag upstream:
https://github.com/flameshot-org/flameshot/blob/3d21e4967b68e9ce80fb2238857aa1bf12c7b905/src/CMakeLists.txt#L222
