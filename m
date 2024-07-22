From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_markdown-oxide:_0.0.21_=E2=86=92_0.23.1?=
Date: Mon, 22 Jul 2024 08:58:37 +0000
Message-ID: <329100.c2242442226@nixpkgs.nixlore.dev>
In-Reply-To: <329100@nixpkgs.nixlore.dev>
References: <329100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329100#issuecomment-2242442226
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can

1. update to a unstable version
2. apply the commit as a patch
3. set `env.RUSTC_BOOTSTRAP = 1;` to use nightly features.
