From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_gcc:_gcc=5F13_=E2=86=92_gcc=5F14?=
Date: Mon, 16 Sep 2024 12:33:57 +0000
Message-ID: <340612.c2352792871@nixpkgs.nixlore.dev>
In-Reply-To: <340612@nixpkgs.nixlore.dev>
References: <340612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340612#issuecomment-2352792871
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libaom no longer builds on aarch64-linux due to an internal compiler error, which I have [reported](https://gcc.gnu.org/bugzilla/show_bug.cgi?id=116737) upstream.  That breaks 26810 packages.  Continuing to discuss and investigate in #staging:nixos.org.
