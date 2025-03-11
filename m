From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/heimdal: add heimdal maintainers as nixos test maintainers
Date: Tue, 11 Mar 2025 17:53:19 +0000
Message-ID: <389033.patch.757812cb6b45@nixpkgs.nixlore.dev>
In-Reply-To: <389033@nixpkgs.nixlore.dev>
References: <389033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389033/commits/757812cb6b4557e0380ea5d44567cc910238f00c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kerberos/heimdal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kerberos/heimdal.nix b/nixos/tests/kerberos/heimdal.nix
index 54d56fdcec9e..f12141d94627 100644
--- a/nixos/tests/kerberos/heimdal.nix
+++ b/nixos/tests/kerberos/heimdal.nix
@@ -254,6 +254,6 @@ import ../make-test-python.nix (
           server.send_chars("clear\n")
       '';
 
-    meta.maintainers = [ pkgs.lib.maintainers.dblsaiko ];
+    meta.maintainers = pkgs.heimdal.meta.maintainers;
   }
 )
