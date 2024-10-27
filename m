From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib/systems:_use_execline=E2=80=99s_exec_instea?= =?utf-8?q?d_of_runtimeShell?=
Date: Sun, 27 Oct 2024 22:58:12 +0000
Message-ID: <324071.c2440207365@nixpkgs.nixlore.dev>
In-Reply-To: <324071@nixpkgs.nixlore.dev>
References: <324071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324071#issuecomment-2440207365
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds 110 paths to drv deps in some cases https://github.com/NixOS/nixpkgs/pull/351768.

Through `execline-man-pages` using `fetchFromSourcehut`(`fetchzip`), they should be disabled when it's used here in emulators.
