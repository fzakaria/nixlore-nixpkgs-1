From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.modules.importApply:_Fix_doc_typo;_`=5Fkey`?= =?utf-8?q?_=E2=86=92_`key`?=
Date: Thu, 08 May 2025 14:55:47 +0000
Message-ID: <405274.c2863350922@nixpkgs.nixlore.dev>
In-Reply-To: <405274@nixpkgs.nixlore.dev>
References: <405274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405274#issuecomment-2863350922
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the nixos & nixpkgs manual builds are failing to even find the PR branch:

> Error: fatal: couldn't find remote ref refs/pull/405274/merge

https://github.com/NixOS/nixpkgs/actions/runs/14909396039/job/41879675884?pr=405274#step:2:55

Guessing this is an issue with GitHub itself, rather than the CI or this PR.
