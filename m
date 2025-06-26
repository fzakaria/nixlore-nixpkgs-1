From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/installation-device:_don=E2=80=99t_includ?= =?utf-8?q?e_`stdenv`?=
Date: Thu, 26 Jun 2025 21:14:44 +0000
Message-ID: <418267.c3010079399@nixpkgs.nixlore.dev>
In-Reply-To: <418267@nixpkgs.nixlore.dev>
References: <418267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418267#issuecomment-3010079399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installer tests need fixing, e.g. `nixosTests.installer.simpleUefiSystemdBoot`, most likely simply by adding `stdenv` into extra inputs (don't recall where exactly off the top of my head).
