From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jextract: 2024-03-13 -> 2025-01-22 (JDK 23)
Date: Fri, 21 Feb 2025 19:53:32 +0000
Message-ID: <384028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384028
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Upgrade to build with recent `jextract` that works with JDK 23 (2025-01-22 commit) from the `master` branch of `jextract`. See Issue #354591.

## Things done

I've done minimal testing locally on darwin-aarch64 and it seems to be working. I will do more testing and then remove "DRAFT" from this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/384028
base-commit: 3ac3a47fd4705dde1e2138cb184800dff7b3505b
