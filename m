From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_treewide:_don=E2=80=99t_set_`ulimit_-n`_in_buil?= =?utf-8?q?ds?=
Date: Mon, 28 Oct 2024 02:23:45 +0000
Message-ID: <351783.c2440403663@nixpkgs.nixlore.dev>
In-Reply-To: <351783@nixpkgs.nixlore.dev>
References: <351783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351783#issuecomment-2440403663
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that this was actually caused by a Hydra misconfiguration that affected Linux too (albeit to a lesser degree). We’re in the process of testing a fix and if it all goes well then we can probably do the tree‐wide portion of this without the `stdenv` change.
