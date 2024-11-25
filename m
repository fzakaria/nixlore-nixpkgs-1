From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/lib/test-driver:_fix_linting_after_compat?= =?utf-8?q?ibility_clean=E2=80=90up?=
Date: Mon, 25 Nov 2024 17:32:36 +0000
Message-ID: <359060.c2498633431@nixpkgs.nixlore.dev>
In-Reply-To: <359060@nixpkgs.nixlore.dev>
References: <359060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359060#issuecomment-2498633431
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably best to test that at least one NixOS test can pass after making test driver changes 😅 Thankfully it was an easy fix (and `staging` breakage doesn’t hurt too much).
