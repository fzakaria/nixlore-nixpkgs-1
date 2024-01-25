From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia-x11:_add_an_assert_that_`useSettings`_im?= =?utf-8?q?plies_more_than_`libsO=E2=80=A6?=
Date: Thu, 25 Jan 2024 10:12:48 +0000
Message-ID: <278915.c1909822312@nixpkgs.nixlore.dev>
In-Reply-To: <278915@nixpkgs.nixlore.dev>
References: <278915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278915#issuecomment-1909822312
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I completely missed the fact that `libsOnly` / `useSettings` are in different sets of arguments. Proposed the revert: https://github.com/NixOS/nixpkgs/pull/283729

My apologies for such a long delay.
