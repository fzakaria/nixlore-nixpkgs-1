From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eslint: fix darwin
Date: Sat, 07 Sep 2024 22:30:54 +0000
Message-ID: <340396.patch.964e93cbf5bb@nixpkgs.nixlore.dev>
In-Reply-To: <340396@nixpkgs.nixlore.dev>
References: <340396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340396/commits/964e93cbf5bb9e463f32c52878b3cf1baf1f2b04
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/eslint/package-lock.json | 6221 +++++++++++++++++-----
 pkgs/by-name/es/eslint/package.nix       |   17 +-
 2 files changed, 4754 insertions(+), 1484 deletions(-)

[nixlore: this patch is 653664 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/es/eslint/package-lock.json b/pkgs/by-name/es/eslint/package-lock.json
diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/964e93cbf5bb9e463f32c52878b3cf1baf1f2b04.patch
