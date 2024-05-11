From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] betaflight-configurator_10_9: init at 10.9.0
Date: Sat, 11 May 2024 10:23:40 +0000
Message-ID: <310811.patch.f8a17e577237@nixpkgs.nixlore.dev>
In-Reply-To: <310811@nixpkgs.nixlore.dev>
References: <310811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310811/commits/f8a17e5772370e0c68d42e43c3dc4c88d9cd6a7a
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e672dcce179..584c7a8a3f07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18303,6 +18303,10 @@ with pkgs;
     version = "10.10.0";
     sha256 = "sha256-UB5Vr5wyCUZbOaQNckJQ1tAXwh8VSLNI1IgTiJzxV08";
   };
+  betaflight-configurator10_9 = callPackage ../by-name/be/betaflight-configurator/package.nix {
+    version = "10.9.0";
+    sha256 = "0lkf7llbcw2l7r28g3djwgblb91k0685hlvvbiryvnhi2b4cqp7l";
+  };
 
   ### MISC
 
