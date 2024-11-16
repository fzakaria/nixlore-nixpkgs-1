From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ibus:_1.5.30_=E2=86=92_1.5.31?=
Date: Sat, 16 Nov 2024 11:27:48 +0000
Message-ID: <354803.c2480529589@nixpkgs.nixlore.dev>
In-Reply-To: <354803@nixpkgs.nixlore.dev>
References: <354803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354803#issuecomment-2480529589
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fcitx5-mozc` build failure is caused by a recent update to the bazel package. It may be fixed by this PR: https://github.com/NixOS/nixpkgs/pull/355723.
