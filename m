From: "valodzka" <valodzka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dockerTools: fixup proot/fakeroot code - exclude also dev
Date: Thu, 02 May 2024 19:55:54 +0000
Message-ID: <308603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308603
X-GitHub-Login: valodzka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finish work of commit 49119155125e4ce346e2881eb5dd2f79515b8e18 of @Mic92, avoid to arhive also /dev which can fail and never usefull in containers

## Description of changes

Fix issues with docker build include unnecessary /dev directory

---
GitHub: https://github.com/NixOS/nixpkgs/pull/308603
base-commit: a6f8947d5a77b88ff43625408e2685c0be100a9b
