From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] nixos/heimdal: add heimdal maintainers as nixos test maintainers
Date: Wed, 22 Jan 2025 00:20:08 +0000
Message-ID: <375685.patch.a217b8f30638@nixpkgs.nixlore.dev>
In-Reply-To: <375685@nixpkgs.nixlore.dev>
References: <375685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375685/commits/a217b8f3063870fc258461d0630433a9d5247b9b
X-GitHub-Login: nelzblooket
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
