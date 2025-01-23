From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] stract: add ngi team to maintainers
Date: Thu, 23 Jan 2025 15:50:50 +0000
Message-ID: <376162.patch.cfd6f1a73968@nixpkgs.nixlore.dev>
In-Reply-To: <376162@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162/commits/cfd6f1a739688f941b1758b968d22e3aba2d9d05
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stract/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
index fac825fe52cb..671028ddc5fa 100644
--- a/pkgs/by-name/st/stract/package.nix
+++ b/pkgs/by-name/st/stract/package.nix
@@ -65,6 +65,11 @@ rustPlatform.buildRustPackage {
     description = "Open source web search engine hosted at stract.com targeted towards tinkerers and developers.";
     homepage = "https://github.com/StractOrg/stract";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ ailsa-sun ];
+    maintainers =
+      with lib.maintainers;
+      [
+        ailsa-sun
+      ]
+      ++ lib.teams.ngi.members;
   };
 }
