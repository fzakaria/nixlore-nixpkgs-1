From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ntfy: update homepage
Date: Tue, 25 Mar 2025 10:30:06 +0000
Message-ID: <393043.patch.a57dc73e707e@nixpkgs.nixlore.dev>
In-Reply-To: <393043@nixpkgs.nixlore.dev>
References: <393043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393043/commits/a57dc73e707e7c5b0a91dce0974b3cb8b1428944
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nt/ntfy/package.nix b/pkgs/by-name/nt/ntfy/package.nix
index 5cb782c08d04..2cfbace33ecf 100644
--- a/pkgs/by-name/nt/ntfy/package.nix
+++ b/pkgs/by-name/nt/ntfy/package.nix
@@ -125,7 +125,7 @@ python.pkgs.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Utility for sending notifications, on demand and when commands finish";
-    homepage = "https://ntfy.rtfd.org/";
+    homepage = "https://ntfy.readthedocs.io/en/latest/";
     license = licenses.gpl3;
     maintainers = with maintainers; [ kamilchm ];
     mainProgram = "ntfy";
