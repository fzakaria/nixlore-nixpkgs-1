From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libAppleWM: 1.4.1 -> 1.4.1-unstable-2021-01-04
Date: Wed, 30 Oct 2024 19:50:53 +0000
Message-ID: <351776.c2448231598@nixpkgs.nixlore.dev>
In-Reply-To: <351776@nixpkgs.nixlore.dev>
References: <351776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351776#issuecomment-2448231598
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `mirror://` line in `pkgs/servers/x11/xorg/tarballs.list` needs changing to an archive link like the `https://gitlab.freedesktop.org/xorg/driver/xf86-video-nouveau/-/archive/3ee7cbca8f9144a3bb5be7f71ce70558f548d268/xf86-video-nouveau-3ee7cbca8f9144a3bb5be7f71ce70558f548d268.tar.bz2` that’s already present, and then I guess `generate-expr-from-tarballs.pl` does the rest?
