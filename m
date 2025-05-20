From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Minor fixes to .desktop file
Date: Tue, 20 May 2025 13:14:29 +0000
Message-ID: <408735.c2894370169@nixpkgs.nixlore.dev>
In-Reply-To: <408735@nixpkgs.nixlore.dev>
References: <408735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408735#issuecomment-2894370169
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AUR package has `anytype.desktop` in lowercase: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=anytype-bin

Because we can't control the Wayland app ID, we should name the .desktop file to be equal to it instead. Here's some links about related topics:

https://specifications.freedesktop.org/desktop-entry-spec/latest/file-naming.html

https://wayland.app/protocols/xdg-shell#xdg_toplevel:request:set_app_id

https://nicolasfella.de/posts/importance-of-desktop-file-mapping/
