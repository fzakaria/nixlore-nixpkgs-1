From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge: mark as insecure
Date: Sat, 26 Apr 2025 13:41:09 +0000
Message-ID: <402033.patch.0b72d8acef12@nixpkgs.nixlore.dev>
In-Reply-To: <402033@nixpkgs.nixlore.dev>
References: <402033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402033/commits/0b72d8acef12879487f57a7c7127cc817462ab5a
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 86cb3cfe303c..70ff15a73817 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -87,6 +87,9 @@ let
       Guanran928
       bot-wxt1221
     ];
+    knownVulnerabilities = [
+      "https://github.com/clash-verge-rev/clash-verge-rev/issues/3428"
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
