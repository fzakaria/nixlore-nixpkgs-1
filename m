From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_vector:_0.34.2_=E2=86=92_0.35.0?=
Date: Fri, 12 Jan 2024 02:06:23 +0000
Message-ID: <280027.c1888300278@nixpkgs.nixlore.dev>
In-Reply-To: <280027@nixpkgs.nixlore.dev>
References: <280027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280027#issuecomment-1888300278
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, I've got it to compile on local by replacing
rust-jemalloc-sys with , rust-jemalloc-sys-unprefixed
with that change, no patch is needed, do you want to test that on your end too to make sure I'm not halucinating ?
if the change works for you, feel free to push that and I can run nixpkgs-review on the PR.
