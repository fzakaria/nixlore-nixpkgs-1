From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pymilvus
Date: Fri, 25 Oct 2024 07:41:32 +0000
Message-ID: <351102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351102
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On staging-next, `python3Packages.pymilvus` is broken.

Bulk upgrading from 2.3.6 to 2.4.7 (https://github.com/NixOS/nixpkgs/pull/345326) requires a new package `milvus-lite` (https://github.com/NixOS/nixpkgs/issues/351103) which is not in `nixpkgs`: https://github.com/milvus-io/pymilvus/compare/v2.3.6..v2.4.7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351102
