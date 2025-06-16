From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Mon, 16 Jun 2025 22:18:27 +0000
Message-ID: <386514.c2978326125@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2978326125
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears (according to my bisect) that updating gobject-introspection (73b1018231d94b9a34871c622b6af2fde6dfafc0) [broke](https://hydra.nixos.org/build/297307240) `haskellPackages.gi-soup2`: https://github.com/haskell-gi/haskell-gi/issues/472
