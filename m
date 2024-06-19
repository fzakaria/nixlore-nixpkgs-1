From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] qmplay2: set strictDeps
Date: Wed, 19 Jun 2024 15:47:21 +0000
Message-ID: <321056.patch.3900d02aa877@nixpkgs.nixlore.dev>
In-Reply-To: <321056@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056/commits/3900d02aa87758b00c758040b489433d8ae48afb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmplay2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 89275e9f7d49..48bee1bf7bb9 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.qttools
   ];
 
+  strictDeps = true;
+
   # Because we think it is better to use only lowercase letters!
   # But sometimes we come across case-insensitive filesystems...
   postInstall = ''
