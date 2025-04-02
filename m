From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_gst=5Fall=5F1:_1.24.10_=E2=86=92_1.26.0?=
Date: Wed, 02 Apr 2025 21:29:10 +0000
Message-ID: <390268.c2773784291@nixpkgs.nixlore.dev>
In-Reply-To: <390268@nixpkgs.nixlore.dev>
References: <390268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390268#issuecomment-2773784291
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gst_all_1.gst-plugins-bad` built for me on this branch. What system and commit are you building it on?

i built it on aarch64-linux on latest staging. That does have some commits of my own against gst-bad which is why i first assumed to have broken it myself, but after explicitly reverting those it still failed.
The exact commit was 15e5151e311f99609c4c2f0c423ab1f69519d6aa
