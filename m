From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_alsa-ucm-conf:_1.2.15.1_=E2=86=92_1.2.15.3-unst?= =?utf-8?q?able-2026-01-29;_validate_in_alsa-lib?=
Date: Tue, 29 Jul 2025 19:18:35 +0000
Message-ID: <392058.r3068866003@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058#pullrequestreview-3068866003
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `sed` expressions in the final `postPatch` are still easy to understand.

And when I noticed the usage of `finalAttrs.executablePkgs`, I made sense of why you had written the nix expression as it is.

Reviewed-by: roastiek <roastiek@users.noreply.github.com>
