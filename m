From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windmill: use vendor cargo lock
Date: Wed, 12 Mar 2025 19:34:23 +0000
Message-ID: <389329.patch.f6a2d8e6c39a@nixpkgs.nixlore.dev>
In-Reply-To: <389329@nixpkgs.nixlore.dev>
References: <389329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389329/commits/f6a2d8e6c39a59808961e21a009427615162b865
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windmill/Cargo.lock  | 14648 -------------------------
 pkgs/by-name/wi/windmill/package.nix |    15 +-
 2 files changed, 2 insertions(+), 14661 deletions(-)
 delete mode 100644 pkgs/by-name/wi/windmill/Cargo.lock

[nixlore: this patch is 354341 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/wi/windmill/Cargo.lock b/pkgs/by-name/wi/windmill/Cargo.lock
diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f6a2d8e6c39a59808961e21a009427615162b865.patch
