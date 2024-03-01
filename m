From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dialect: add aleksana as maintainer
Date: Fri, 01 Mar 2024 10:43:52 +0000
Message-ID: <292525.patch.699dec5ffee2@nixpkgs.nixlore.dev>
In-Reply-To: <292525@nixpkgs.nixlore.dev>
References: <292525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292525/commits/699dec5ffee2b1720b24633c38bf608437ef282b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dialect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/dialect/default.nix b/pkgs/applications/misc/dialect/default.nix
index 9ea194a24cf4..2e73b9f2d005 100644
--- a/pkgs/applications/misc/dialect/default.nix
+++ b/pkgs/applications/misc/dialect/default.nix
@@ -86,7 +86,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://github.com/dialect-app/dialect";
     description = "A translation app for GNOME";
-    maintainers = with maintainers; [ linsui ];
+    maintainers = with maintainers; [ linsui aleksana ];
     license = licenses.gpl3Plus;
     mainProgram = "dialect";
     platforms = platforms.linux;
