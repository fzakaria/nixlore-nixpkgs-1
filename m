From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_adns:_clean=E2=80=90ups_and_fixes?=
Date: Mon, 11 Nov 2024 22:28:46 +0000
Message-ID: <355171.c2469194610@nixpkgs.nixlore.dev>
In-Reply-To: <355171@nixpkgs.nixlore.dev>
References: <355171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355171#issuecomment-2469194610
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I’ve considered upstreaming this although a problem is that it’s a very old‐style Autotools build and I don’t really know the correct way to do OS‐correct library naming in that context; I could send a bug report, though. I’m running a `nixpkgs-review` to make sure the `.so` → `.dylib` change doesn’t break anything.
