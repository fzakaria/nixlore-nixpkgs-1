From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vector: remove huge vendored Cargo.lock file
Date: Mon, 13 Jan 2025 09:08:21 +0000
Message-ID: <373392.patch.78f43e5510d2@nixpkgs.nixlore.dev>
In-Reply-To: <373392@nixpkgs.nixlore.dev>
References: <373392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373392/commits/78f43e5510d23adfd5c04d1d450fed2f600a348d
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/Cargo.lock  | 12281 ---------------------------
 pkgs/tools/misc/vector/default.nix |    14 +-
 2 files changed, 2 insertions(+), 12293 deletions(-)
 delete mode 100644 pkgs/tools/misc/vector/Cargo.lock

[nixlore: this patch is 303043 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/misc/vector/Cargo.lock b/pkgs/tools/misc/vector/Cargo.lock
diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/78f43e5510d23adfd5c04d1d450fed2f600a348d.patch
