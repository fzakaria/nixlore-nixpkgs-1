From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qt: `qt.platformTheme = "gtk2";` breaks qt6 programs (`pcmanfm-qt`, `telegram-desktop` and `keepassxc`) in a pure wayland environment
Date: Sun, 15 Jun 2025 19:55:26 +0000
Message-ID: <342115.c2974664668@nixpkgs.nixlore.dev>
In-Reply-To: <342115@nixpkgs.nixlore.dev>
References: <342115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342115#issuecomment-2974664668
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So for the actual request here - gtk2 apps in a pure wayland environment, that's never going to work. gtk2 apps will only run via xwayland (or X11) so the behavior here is expected and has nothing to do with nix(os).
