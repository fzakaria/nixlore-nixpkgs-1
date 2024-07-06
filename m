From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ceph: fix build
Date: Sat, 06 Jul 2024 14:48:29 +0000
Message-ID: <325059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325059
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for regression: https://github.com/NixOS/nixpkgs/pull/314945#issuecomment-2211678989

> Could NOT find uring (missing: URING_LIBRARIES)

CC @PedroHLC @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/325059
base-commit: bedbc6e36edd7934df5e09612c245e5783084427
