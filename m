From: "25huizengek1" <25huizengek1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitbutler: 0.14.19 -> 0.15.2
Date: Thu, 10 Jul 2025 21:22:05 +0000
Message-ID: <424156.patch.292067cb2eb8@nixpkgs.nixlore.dev>
In-Reply-To: <424156@nixpkgs.nixlore.dev>
References: <424156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424156/commits/292067cb2eb8bd94740a1ff3434b72c8e3f3c3fb
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler/Cargo.lock          | 11172 ++++++++++++++++
 .../build-dependencies-before-frontend.patch  |    60 +
 pkgs/by-name/gi/gitbutler/package.nix         |    37 +-
 .../vendor-gix-testtools-from-github.patch    |    38 +
 4 files changed, 11301 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/gi/gitbutler/Cargo.lock
 create mode 100644 pkgs/by-name/gi/gitbutler/build-dependencies-before-frontend.patch
 create mode 100644 pkgs/by-name/gi/gitbutler/vendor-gix-testtools-from-github.patch

[nixlore: this patch is 274909 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/gi/gitbutler/Cargo.lock b/pkgs/by-name/gi/gitbutler/Cargo.lock
diff --git a/pkgs/by-name/gi/gitbutler/build-dependencies-before-frontend.patch b/pkgs/by-name/gi/gitbutler/build-dependencies-before-frontend.patch
diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
diff --git a/pkgs/by-name/gi/gitbutler/vendor-gix-testtools-from-github.patch b/pkgs/by-name/gi/gitbutler/vendor-gix-testtools-from-github.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/292067cb2eb8bd94740a1ff3434b72c8e3f3c3fb.patch
