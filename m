From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GNOME staging updates 2025-01-18
Date: Sun, 16 Feb 2025 20:35:21 +0000
Message-ID: <374714.c2661605463@nixpkgs.nixlore.dev>
In-Reply-To: <374714@nixpkgs.nixlore.dev>
References: <374714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374714#issuecomment-2661605463
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous GNOME staging update PR got backported to the stable branch. Should we also backport this PR?

Gtk 4.16.12 contains a fix that prevents GNOME Console from crashing when the Orca screen reader is on (see https://gitlab.gnome.org/GNOME/console/-/issues/414#note_2352513). If this PR should not be backported as a whole, I'll backport the gtk4 update instead.
