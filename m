From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_21.0.0-unstable-2025-03-30_?= =?utf-8?q?->_21.0.0-unstable-2025-=E2=80=A6?=
Date: Mon, 07 Apr 2025 17:21:58 +0000
Message-ID: <396722.c2784062810@nixpkgs.nixlore.dev>
In-Reply-To: <396722@nixpkgs.nixlore.dev>
References: <396722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396722#issuecomment-2784062810
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did `gclient2nix` end up in there? Also, you should be building `llvmPackages_git.clang` which you have to manually specify as it's an alias.
