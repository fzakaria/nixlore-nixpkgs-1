From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] waypaper: add prince213 to maintainers
Date: Sat, 17 May 2025 15:10:29 +0000
Message-ID: <408011.patch.596df5fc813f@nixpkgs.nixlore.dev>
In-Reply-To: <408011@nixpkgs.nixlore.dev>
References: <408011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408011/commits/596df5fc813f11540b6ad646029d2eeea0e983e2
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypaper/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waypaper/package.nix b/pkgs/by-name/wa/waypaper/package.nix
index 8d3b0018582f..5db5c9e1e2c8 100644
--- a/pkgs/by-name/wa/waypaper/package.nix
+++ b/pkgs/by-name/wa/waypaper/package.nix
@@ -57,7 +57,10 @@ python3.pkgs.buildPythonApplication rec {
     '';
     homepage = "https://github.com/anufrievroman/waypaper";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ totalchaos ];
+    maintainers = with maintainers; [
+      prince213
+      totalchaos
+    ];
     platforms = platforms.linux;
   };
 }
