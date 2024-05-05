From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Sun, 05 May 2024 20:35:40 +0000
Message-ID: <309293.c2094939980@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2094939980
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, `$HOME/.config/tetrio-desktop` got regenerated, I logged in again, no settings changed. The bug is still happening, but by running `tetrio` with `NIXOS_OZONE_WL=true`, it's SO laggy but no bug...

Will see if I can get Wayland in my Ubuntu VM and try there, and also try in Plasma X11 (I think I have it) later
