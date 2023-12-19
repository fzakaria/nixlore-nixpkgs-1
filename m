From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_argos:_unstable-20230404_=E2=86=92_unstable-202?= =?utf-8?q?3-09-26?=
Date: Tue, 19 Dec 2023 15:31:37 +0000
Message-ID: <274134.c1862988272@nixpkgs.nixlore.dev>
In-Reply-To: <274134@nixpkgs.nixlore.dev>
References: <274134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274134#issuecomment-1862988272
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, i consider the git messages at best a heuristic of what is actually affected by the change. All tooling that parse the commit titles must deal with a lot of fuzz and provide multiple fallbacks

They do however drive the thought process on how to split commits into distinct atomic changes, which did not fail in this PR.
