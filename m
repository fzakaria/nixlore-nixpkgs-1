From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dialect: remove linsui from maintainers
Date: Fri, 01 Mar 2024 10:43:53 +0000
Message-ID: <292525.patch.cf4167932d6f@nixpkgs.nixlore.dev>
In-Reply-To: <292525@nixpkgs.nixlore.dev>
References: <292525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292525/commits/cf4167932d6fffd22041f0038ceb21476fe96048
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dialect/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/dialect/default.nix b/pkgs/applications/misc/dialect/default.nix
index 2e73b9f2d005..1edf76e1e987 100644
--- a/pkgs/applications/misc/dialect/default.nix
+++ b/pkgs/applications/misc/dialect/default.nix
@@ -86,7 +86,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     homepage = "https://github.com/dialect-app/dialect";
     description = "A translation app for GNOME";
-    maintainers = with maintainers; [ linsui aleksana ];
+    maintainers = with maintainers; [ aleksana ];
     license = licenses.gpl3Plus;
     mainProgram = "dialect";
     platforms = platforms.linux;
