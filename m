From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rustPlatform.importCargoLock:_prevent_failure_l?= =?utf-8?q?inking_to_crates_that_=E2=80=A6?=
Date: Thu, 08 May 2025 08:12:08 +0000
Message-ID: <405158.r2824194243@nixpkgs.nixlore.dev>
In-Reply-To: <405158@nixpkgs.nixlore.dev>
References: <405158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405158#pullrequestreview-2824194243
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In general this looks good!

Would it be possible for you to add a test for this behavior? See `pkgs/build-support/rust/test/import-cargo-lock`.

Also, please rebase to staging (but we can also do that pre-merge, to make it easier for you to hack on it).
