From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell_generic-builder:_fix_issues_with_GHC=5F?= =?utf-8?q?PACKAGE=5FPATH_in_checkPha=E2=80=A6?=
Date: Mon, 20 May 2024 16:58:35 +0000
Message-ID: <311912.c2120838453@nixpkgs.nixlore.dev>
In-Reply-To: <311912@nixpkgs.nixlore.dev>
References: <311912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311912#issuecomment-2120838453
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@locallycompact No that is the withPackages wrapper and your GHC disagreeing where the package db is located. It seems suspicious to me that your GHC has the version number `9.10` with nothing else. Likely that's causing the problem.
