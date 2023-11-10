From: "Nojus D." <contact@nojus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] parsec-bin: add pabloaul to maintainers
Date: Fri, 10 Nov 2023 23:10:22 +0000
Message-ID: <266745.patch.cac5a123257c@nixpkgs.nixlore.dev>
In-Reply-To: <266745@nixpkgs.nixlore.dev>
References: <266745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266745/commits/cac5a123257c790a00d0e84ae97aad3a11fcc613
X-GitHub-Login: pabloaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/parsec/bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
index a52729d52c77..debcae922e67 100644
--- a/pkgs/applications/misc/parsec/bin.nix
+++ b/pkgs/applications/misc/parsec/bin.nix
@@ -108,7 +108,7 @@ stdenvNoCC.mkDerivation {
     changelog = "https://parsec.app/changelog";
     description = "Remote streaming service client";
     license = licenses.unfree;
-    maintainers = with maintainers; [ arcnmx ];
+    maintainers = with maintainers; [ arcnmx pabloaul ];
     platforms = platforms.linux;
     mainProgram = "parsecd";
   };
