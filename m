From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qt6Packages.libqglviewer: init at 2.9.1
Date: Mon, 14 Oct 2024 15:02:19 +0000
Message-ID: <348549.patch.9dc66d61ba7f@nixpkgs.nixlore.dev>
In-Reply-To: <348549@nixpkgs.nixlore.dev>
References: <348549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348549/commits/9dc66d61ba7f464d20948ba6751c58a98a34a6e8
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt6-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 237a4757afb3..bacde47aff79 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -56,6 +56,8 @@ makeScopeWithSplicing' {
   kquickimageedit = callPackage ../development/libraries/kquickimageedit { };
   libqaccessibilityclient = callPackage ../development/libraries/libqaccessibilityclient { };
 
+  libqglviewer = callPackage ../development/libraries/libqglviewer { };
+
   libqtpas = callPackage ../development/compilers/fpc/libqtpas.nix { };
 
   libquotient = callPackage ../development/libraries/libquotient { };
