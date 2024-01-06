From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssh: cherry-pick fix for gcc13 ICE on powerpc64
Date: Sat, 06 Jan 2024 18:52:01 +0000
Message-ID: <279216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279216
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

The latest openssh version-bump will fail to build on powerpc64 when using gcc13 (which is in currently nixpkgs staging).  This commit cherry-picks a merged-upstream fix for the issue.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] powerpc64le-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/279216
base-commit: dcfbff94de55cf53f77bec12e9a3955d3c7aeff6
