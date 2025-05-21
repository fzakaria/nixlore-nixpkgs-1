From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Wed, 21 May 2025 10:32:02 +0000
Message-ID: <407728.c2897450984@nixpkgs.nixlore.dev>
In-Reply-To: <407728@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#issuecomment-2897450984
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we are good. Let's just fix up the git move and update `doc/release-notes/rl-2505.section.md` in a separate commit (there is a release note about z3 there).

I think we should be able to backport this, as it is not really breaking since no one would have depended on z3_4_14 anyway and the aliases are good to have.
