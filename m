From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanovna-qt: disable auto updates
Date: Tue, 04 Feb 2025 09:47:24 +0000
Message-ID: <379303.patch.375e045677d1@nixpkgs.nixlore.dev>
In-Reply-To: <379303@nixpkgs.nixlore.dev>
References: <379303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379303/commits/375e045677d13e52b808aefbb8583fafdcb7f69b
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanovna-qt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/na/nanovna-qt/package.nix b/pkgs/by-name/na/nanovna-qt/package.nix
index a507cab49a20..370e3d06fd5c 100644
--- a/pkgs/by-name/na/nanovna-qt/package.nix
+++ b/pkgs/by-name/na/nanovna-qt/package.nix
@@ -12,6 +12,8 @@
 stdenv.mkDerivation rec {
   pname = "nanovna-qt";
   # 20200507 dropped support for NanoVNA V2.2
+  # We could add later versions as separate packages if someone needs, but not updating it
+  # nixpkgs-update: no auto update
   version = "20200403";
 
   src = fetchFromGitHub {
