From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.39-5 -> 2.39-31
Date: Wed, 17 Apr 2024 19:27:52 +0000
Message-ID: <304877.patch.5ffabd61d0a8@nixpkgs.nixlore.dev>
In-Reply-To: <304877@nixpkgs.nixlore.dev>
References: <304877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304877/commits/5ffabd61d0a8a8745e4f0feab4cae9ac7224c11c
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes GLIBC-SA-2024-0004 (CVE-2024-2961).
https://sourceware.org/git/?p=glibc.git;a=blob;f=advisories/GLIBC-SA-2024-0004;h=23a8115d63218b5e8985ecdfcc471632e347b225;hb=refs/heads/master
---
 .../libraries/glibc/2.39-master.patch         | 8518 +++++++++++++++++
 pkgs/development/libraries/glibc/common.nix   |    4 +-
 2 files changed, 8520 insertions(+), 2 deletions(-)

[nixlore: this patch is 314112 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/2.39-master.patch b/pkgs/development/libraries/glibc/2.39-master.patch
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5ffabd61d0a8a8745e4f0feab4cae9ac7224c11c.patch
