From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lls: add self as maintainer
Date: Fri, 11 Oct 2024 12:29:03 +0000
Message-ID: <347917.patch.210efe767da1@nixpkgs.nixlore.dev>
In-Reply-To: <347917@nixpkgs.nixlore.dev>
References: <347917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347917/commits/210efe767da1e71af512bdda57c11664a52a31a5
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/lls/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/lls/default.nix b/pkgs/applications/networking/lls/default.nix
index 77535a4f4b15..91733f7d2488 100644
--- a/pkgs/applications/networking/lls/default.nix
+++ b/pkgs/applications/networking/lls/default.nix
@@ -19,7 +19,10 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Tool to list listening sockets";
     license = licenses.mit;
-    maintainers = [ maintainers.k900 ];
+    maintainers = [
+      maintainers.k900
+      maintainers.jcaesar
+    ];
     platforms = platforms.linux;
     homepage = "https://github.com/jcaesar/lls";
     mainProgram = "lls";
