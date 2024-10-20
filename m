From: "Laurent Meunier" <laurent@deltalima.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] opentrack: fix X-Plane SDK URL
Date: Sun, 20 Oct 2024 08:32:15 +0000
Message-ID: <349971.patch.3fb7bd4a3b0a@nixpkgs.nixlore.dev>
In-Reply-To: <349971@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971/commits/3fb7bd4a3b0aea7fa936a8b01e862805aaf21738
X-GitHub-Login: lmeunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/opentrack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
index 0f08afcafe8d..5547b8601aa0 100644
--- a/pkgs/applications/misc/opentrack/default.nix
+++ b/pkgs/applications/misc/opentrack/default.nix
@@ -24,7 +24,7 @@
 
   # license.txt inside the zip file is MIT
   xplaneSdk = fetchzip {
-    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sample_templates/XPSDK401.zip";
+    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sdk_zip_files/XPSDK401.zip";
     hash = "sha256-tUT9yV1949QVr5VebU/7esg7wwWkyak2TSA/kQSrbeo=";
   };
 in
