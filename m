From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] process-cpp: Add OPNA2608 to maintainers
Date: Wed, 05 Jun 2024 11:08:39 +0000
Message-ID: <317419.patch.e142513da06c@nixpkgs.nixlore.dev>
In-Reply-To: <317419@nixpkgs.nixlore.dev>
References: <317419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317419/commits/e142513da06c62287cc12517d6ff141456a87ad4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bb62028c0e7dfbfb52a2a93e7f0be1fec1dc15d)
---
 pkgs/development/libraries/process-cpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/process-cpp/default.nix b/pkgs/development/libraries/process-cpp/default.nix
index f73f72e4545d..96032483b4f7 100644
--- a/pkgs/development/libraries/process-cpp/default.nix
+++ b/pkgs/development/libraries/process-cpp/default.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     description = "A simple convenience library for handling processes in C++11";
     homepage = "https://gitlab.com/ubports/development/core/lib-cpp/process-cpp";
     license = with licenses; [ gpl3Only lgpl3Only ];
-    maintainers = with maintainers; [ onny ];
+    maintainers = with maintainers; [ onny OPNA2608 ];
     platforms = platforms.linux;
   };
 }
