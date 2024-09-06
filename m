From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build logseq from source (wip)
Date: Fri, 06 Sep 2024 15:39:48 +0000
Message-ID: <340128.patch.8a31ee8f8c41@nixpkgs.nixlore.dev>
In-Reply-To: <340128@nixpkgs.nixlore.dev>
References: <340128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340128/commits/8a31ee8f8c4118de64fb05848650e2c7d0079b54
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logseq/dist-amplify.patch | 157 ++++++++++++++++
 pkgs/by-name/lo/logseq/package.nix        | 217 ++++++++++++----------
 pkgs/top-level/all-packages.nix           |   2 +-
 3 files changed, 278 insertions(+), 98 deletions(-)
 create mode 100644 pkgs/by-name/lo/logseq/dist-amplify.patch

[nixlore: this patch is 1043862 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/lo/logseq/dist-amplify.patch b/pkgs/by-name/lo/logseq/dist-amplify.patch
diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8a31ee8f8c4118de64fb05848650e2c7d0079b54.patch
