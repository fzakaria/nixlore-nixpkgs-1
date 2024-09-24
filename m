From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bluez-no-python: init
Date: Tue, 24 Sep 2024 01:08:02 +0000
Message-ID: <344094.patch.4852c7d7701d@nixpkgs.nixlore.dev>
In-Reply-To: <344094@nixpkgs.nixlore.dev>
References: <344094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344094/commits/4852c7d7701d104a2e985cb3feed5fe18531a1b8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index efae104aa9bf..9cd267bf29d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25690,6 +25690,10 @@ with pkgs;
     enableExperimental = true;
   };
 
+  bluez-no-python = bluez.override {
+    withPython = false;
+  };
+
   bolt = callPackage ../os-specific/linux/bolt { };
 
   bpf-linker = callPackage ../development/tools/bpf-linker { };
