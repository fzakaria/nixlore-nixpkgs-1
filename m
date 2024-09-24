From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_gcc:_gcc=5F13_=E2=86=92_gcc=5F14?=
Date: Tue, 24 Sep 2024 14:32:56 +0000
Message-ID: <340612.c2371479294@nixpkgs.nixlore.dev>
In-Reply-To: <340612@nixpkgs.nixlore.dev>
References: <340612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340612#issuecomment-2371479294
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've decided to revert this due to multiple internal compiler errors on aarch64.

- https://github.com/NixOS/nixpkgs/pull/344210
