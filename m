From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_radicle-node:_1.0.0-rc.9_=E2=86=92_1.0.0-rc.10,?= =?utf-8?q?_wrappers_and_a_better_package_test?=
Date: Tue, 04 Jun 2024 20:35:24 +0000
Message-ID: <313740.c2148372964@nixpkgs.nixlore.dev>
In-Reply-To: <313740@nixpkgs.nixlore.dev>
References: <313740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313740#issuecomment-2148372964
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amesgen Hmm, looks like @ju1m also got this failure, based on https://github.com/NixOS/nixpkgs/pull/314440/files#diff-0629dcd6451247ef192e1aa0eb390a6d8ce64612b8974870e1b900ef91d1c47dR43-R47 ... let's see what happens on ofborg. Maybe I'll disable that test in this PR...
