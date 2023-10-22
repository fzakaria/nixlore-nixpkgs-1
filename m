From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages: llvm-ffi switch to LLVM-16
Date: Sun, 22 Oct 2023 08:12:09 +0000
Message-ID: <262690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262690
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make `llvm-ffi` use LLVM-16.

However, Hydra currently chooses `llvm-ffi-14.0` where it should use `llvm-ffi-16.0`, instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262690
base-commit: fe8322686d6eccb648d7523f29cbf56acb460e74
