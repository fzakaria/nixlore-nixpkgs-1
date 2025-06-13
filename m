From: "nozwock" <nozwock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_packet:_0.4.0_=E2=86=92_0.5.1?=
Date: Fri, 13 Jun 2025 04:18:23 +0000
Message-ID: <416076.c2968976057@nixpkgs.nixlore.dev>
In-Reply-To: <416076@nixpkgs.nixlore.dev>
References: <416076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416076#issuecomment-2968976057
X-GitHub-Login: nozwock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the extension only looks in two locale directories, the one given by Flatpak, and another being what python considers to be the default locale directory[^1]

Where are the `packet.po` files stored in the installed nix package?

[^1]: https://docs.python.org/3/library/gettext.html#id3
