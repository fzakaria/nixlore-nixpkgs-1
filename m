From: "Ilya Epifanov" <mail@ilya.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inav-configurator6: init at 6.1.0
Date: Sat, 15 Jun 2024 13:24:40 +0000
Message-ID: <320055.patch.db917c00b665@nixpkgs.nixlore.dev>
In-Reply-To: <320055@nixpkgs.nixlore.dev>
References: <320055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320055/commits/db917c00b665cfe16dcf89ecb316a81b7218db5f
X-GitHub-Login: ilya-epifanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 66d04ada431a..96b57463d6d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18304,6 +18304,10 @@ with pkgs;
     hash = "sha256-ZvZxQICa5fnJBTx0aW/hqQCuhQW9MkcVa2sOjPYaPXM=";
     packed = true;
   };
+  inav-configurator6 = callPackage ../applications/science/robotics/inav-configurator {
+    version = "6.1.0";
+    hash = "sha256-HIicfkPM824+T+zNWK9l6VDZd9Yt/1fVTQjYqfqoUSs=";
+  };
 
   ### MISC
 
