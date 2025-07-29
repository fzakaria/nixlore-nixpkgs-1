From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_alsa-ucm-conf:_1.2.15.1_=E2=86=92_1.2.15.3-unst?= =?utf-8?q?able-2026-01-29;_validate_in_alsa-lib?=
Date: Tue, 29 Jul 2025 18:37:23 +0000
Message-ID: <392058.c3133627609@nixpkgs.nixlore.dev>
In-Reply-To: <392058@nixpkgs.nixlore.dev>
References: <392058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392058#issuecomment-3133627609
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a little curious about the `nhlt-dmic-info`. It is a small binary that can be compiled without any dependency, even on `alsa-lib`. So another way could be to split `nhlt-dmic-info` out from the `alsa-utils` package. It is quite possible that it is never used outside of `alsa-ucm-conf`.

But this is really out of the scope of this PR.
