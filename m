From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libb64: fix build with clang 16
Date: Sat, 04 Nov 2023 21:08:30 +0000
Message-ID: <265495.c1793555415@nixpkgs.nixlore.dev>
In-Reply-To: <265495@nixpkgs.nixlore.dev>
References: <265495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265495#issuecomment-1793555415
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265495` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- sysdig

  2 packages failed to build:

- transmission_4-gtk
- transmission_4-gtk.apparmor

  15 packages built:

- libb64
- libtransmission
- libtransmission.apparmor
- libtransmission_4
- libtransmission_4.apparmor
- transmission (transmission_noSystemd)
- transmission-gtk
- transmission-gtk.apparmor
- transmission-qt
- transmission-qt.apparmor
- transmission.apparmor (transmission_noSystemd.apparmor)
- transmission_4
- transmission_4-qt
- transmission_4-qt.apparmor
- transmission_4.apparmor
