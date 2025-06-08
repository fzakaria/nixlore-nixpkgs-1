From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_radicle-node:_1.1_=E2=86=92_1.2?=
Date: Sun, 08 Jun 2025 17:59:48 +0000
Message-ID: <413302.r2908594024@nixpkgs.nixlore.dev>
In-Reply-To: <413302@nixpkgs.nixlore.dev>
References: <413302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413302#pullrequestreview-2908594024
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also preserve the committer date, as upstream does.  This is accessible using `rad --version --json`.
