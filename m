From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_oculante:_0.9.1_=E2=86=92_0.9.2?=
Date: Wed, 26 Feb 2025 22:08:36 +0000
Message-ID: <385273.c2686317183@nixpkgs.nixlore.dev>
In-Reply-To: <385273@nixpkgs.nixlore.dev>
References: <385273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385273#issuecomment-2686317183
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even after fixing this, tests fail in a clean environment anyhow: `thumbnails::test_thumb` seem to assume a dev environment where someone already looked at `tests/*.{png,webp}`.

Given that upstream seems to be a waste of time to engage with, I might just disable the test and get on with life.
