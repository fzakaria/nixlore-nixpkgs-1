From: "tohmais" <callum.wishart@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] add sddm-tokyo-night to all-packages list
Date: Wed, 07 May 2025 01:48:00 +0000
Message-ID: <404806.patch.fc0838c97424@nixpkgs.nixlore.dev>
In-Reply-To: <404806@nixpkgs.nixlore.dev>
References: <404806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404806/commits/fc0838c97424c5fd08a821da096f1539d7070927
X-GitHub-Login: tohmais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af08305faa5c..84a2b730ec46 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11424,6 +11424,8 @@ with pkgs;
 
   sddm-sugar-dark = libsForQt5.callPackage ../data/themes/sddm-sugar-dark { };
 
+  sddm-tokyo-night = libsForQt5.callPackage ../data/themes/sddm-tokyo-night { };
+
   sdrangel = qt6Packages.callPackage ../applications/radio/sdrangel { };
 
   sgx-sdk = callPackage ../os-specific/linux/sgx/sdk { };
