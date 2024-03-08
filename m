From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dialect: fix eval
Date: Fri, 08 Mar 2024 10:05:15 +0000
Message-ID: <294250.patch.d56a43c3587f@nixpkgs.nixlore.dev>
In-Reply-To: <294250@nixpkgs.nixlore.dev>
References: <294250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294250/commits/d56a43c3587fbacd5edacc5f0c02a1a32b9b2e71
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dialect/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/dialect/default.nix b/pkgs/applications/misc/dialect/default.nix
index f9b5082ef035..61414a9b307b 100644
--- a/pkgs/applications/misc/dialect/default.nix
+++ b/pkgs/applications/misc/dialect/default.nix
@@ -88,7 +88,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "A translation app for GNOME";
     maintainers = with maintainers; [ aleksana ];
     license = licenses.gpl3Plus;
-    mainProgram = "dialect";
     platforms = platforms.linux;
     mainProgram = "dialect";
   };
