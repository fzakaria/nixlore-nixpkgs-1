From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_firebird=5F3:_3.0.10_=E2=86=92_3.0.12?=
Date: Thu, 06 Mar 2025 22:37:45 +0000
Message-ID: <371926.c2705097349@nixpkgs.nixlore.dev>
In-Reply-To: <371926@nixpkgs.nixlore.dev>
References: <371926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371926#issuecomment-2705097349
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the modification from `icu` to `icu73`, the build process for firebird_2_5 has encountered failures.

As the current state of the file challenges straightforward maintenance, I propose to refactor and reorganise the entire `firebird/default.nix`. This effort will partition the file into distinct components: `generic.nix`, `2_5.nix`, `3.nix`, and `4.nix.`
