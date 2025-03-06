From: "trollmii" <trollmii@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] IsoBiscuit - Register package to top-level/all-packages.nix
Date: Thu, 06 Mar 2025 09:52:58 +0000
Message-ID: <387549.patch.bdcc868d3603@nixpkgs.nixlore.dev>
In-Reply-To: <387549@nixpkgs.nixlore.dev>
References: <387549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387549/commits/bdcc868d360371cf255b3e453867c9a3731d1fa5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isobiscuit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/isobiscuit/package.nix b/pkgs/by-name/is/isobiscuit/package.nix
index bded33cbed3a..16b6f724035d 100644
--- a/pkgs/by-name/is/isobiscuit/package.nix
+++ b/pkgs/by-name/is/isobiscuit/package.nix
@@ -27,6 +27,6 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "IsoBiscuit is a tool for virtualization, where processes are running in biscuits.";
     license = licenses.asl20;
-    maintainers = with maintainers; [ TrollMii ];
+    maintainers = with maintainers; [ "TrollMii" ];
   };
 }
