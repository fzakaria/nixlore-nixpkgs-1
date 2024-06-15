From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inav-configurator7: init at 7.1.2
Date: Sat, 15 Jun 2024 13:24:54 +0000
Message-ID: <320056.patch.82314f72c554@nixpkgs.nixlore.dev>
In-Reply-To: <320056@nixpkgs.nixlore.dev>
References: <320056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320056/commits/82314f72c554b9c0d4a27a2372a8546070713b93
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd8de9e91d8c..f009d038f77d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17882,6 +17882,10 @@ with pkgs;
     hash = "sha256-ZvZxQICa5fnJBTx0aW/hqQCuhQW9MkcVa2sOjPYaPXM=";
     packed = true;
   };
+  inav-configurator7 = callPackage ../by-name/in/inav-configurator/package.nix {
+    version = "7.1.2";
+    hash = "sha256-+RY8nIy7czEIFhO90IWY0qPOuey3595WelQWJvXk+eY=";
+  };
 
   ### MISC
 
