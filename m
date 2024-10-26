From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_ffmpeg=5F{4,6,7}:_Darwin_clean=E2=80=90ups_and_?= =?utf-8?q?improvements?=
Date: Sat, 26 Oct 2024 12:45:47 +0000
Message-ID: <351188.c2439571033@nixpkgs.nixlore.dev>
In-Reply-To: <351188@nixpkgs.nixlore.dev>
References: <351188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351188#issuecomment-2439571033
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works better, at least for hardware‐accelerated decoding on new OS versions :)

It should behave the same way on old macOS releases but it’s always possible that upstream may have missed some availability checks. That would be a bug we can fix (and upstream the fix for) if it arises, but should be much less relevant once we bump the minimum supported version for 25.05 anyway.
