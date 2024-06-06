From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.libtmux: 0.36.0 -> 0.37.0, tmuxp: 1.46.0 -> 1.47.0
Date: Thu, 06 Jun 2024 16:44:32 +0000
Message-ID: <316971.r2102499438@nixpkgs.nixlore.dev>
In-Reply-To: <316971@nixpkgs.nixlore.dev>
References: <316971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316971#pullrequestreview-2102499438
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Indeed `tests/legacy_api/test_test.py` was removed in https://github.com/tmux-python/libtmux/commit/e881b368209ffb1ef94b6e253d799e226f23d2cf

Please remove `tests/legacy_api/test_test.py` from `disabledTestPaths` (L57).

https://github.com/NixOS/nixpkgs/blob/7e6f90522a57de390243ceb2d65832c48ca1f29a/pkgs/development/python-modules/libtmux/default.nix#L57
