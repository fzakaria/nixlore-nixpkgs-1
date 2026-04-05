From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document: The behavior of `NIXOS_OZONE_WL` is a bit unnatural and undocumented
Date: Sun, 05 Apr 2026 22:26:49 +0000
Message-ID: <291051.c4189633046@nixpkgs.nixlore.dev>
In-Reply-To: <291051@nixpkgs.nixlore.dev>
References: <291051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291051#issuecomment-4189633046
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://www.electronjs.org/blog/electron-38-0, only `ELECTRON_OZONE_PLATFORM_HINT` is mentioned.

` --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"` is the full line activated by `NIXOS_OZONE_WL`.
Aside from that, Discord only updated to Electron 37 in December 2025. I'm not sure if they're on 38 now. Regardless, are we really going to drop extremely popular packages just because "lol update ur Electron nerds"?
