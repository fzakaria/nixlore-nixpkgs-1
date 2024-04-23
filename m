From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Tue, 23 Apr 2024 06:21:58 +0000
Message-ID: <291339.c2071494514@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2071494514
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2071299937

More specifically it is the first glib used to bootstrap the first gobject-introspection that fails. Some merge conflicts are wrongly resolved I guess, in [the original fixup](https://github.com/NixOS/nixpkgs/pull/293682/files#diff-412d507a3b7ec91dfaf84056ca7d6c86a06365470827cc926eaaec1832c8c4da) I would expect  also build [man page](https://github.com/GNOME/glib/commit/031e65808d443f16ce3c492dfe72f24725ca1bd1) on darwin and have `(lib.mesonEnable "introspection" withIntrospection)` on darwin.
