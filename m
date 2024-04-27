From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser segfaults when saving an image on wayland
Date: Sat, 27 Apr 2024 15:47:51 +0000
Message-ID: <307095.c2080944529@nixpkgs.nixlore.dev>
In-Reply-To: <307095@nixpkgs.nixlore.dev>
References: <307095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307095#issuecomment-2080944529
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a permanent workaround using `about:config`:
Set `widget.use-xdg-desktop-portal.file-picker` to `1` (instead of default `2`).

But this only works for systems using `xdg-desktop-portal`.

There is some documentation about these options in the Arch Wiki:
https://wiki.archlinux.org/title/Firefox#XDG_Desktop_Portal_integration
