From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Mon, 08 Apr 2024 16:03:26 +0000
Message-ID: <291339.c2043133201@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2043133201
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is probably running out of memory due to building too many derivations at once. Try building just `webkitgtk` alone. Or maybe try temporarily remove whatever program depends on `webkigtk` – most of packages should have been migrated from 4.0 ABI to `webkitgtk_4_1` (or 6.0 if they also switched to GTK 4) by now, to avoid the need for a third webkit copy.
