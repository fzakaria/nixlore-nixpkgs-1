From: "faust403" <vl.averkov@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove maintainers list because it's cause errors
Date: Fri, 05 Jan 2024 19:09:16 +0000
Message-ID: <278988.patch.0a128c21deed@nixpkgs.nixlore.dev>
In-Reply-To: <278988@nixpkgs.nixlore.dev>
References: <278988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278988/commits/0a128c21deed9640acbfc7623ad4fbdd9faf691c
X-GitHub-Login: faust403
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/blockchains/neutron/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/blockchains/neutron/default.nix b/pkgs/applications/blockchains/neutron/default.nix
index d3219e1e8799..2162331f0dfc 100644
--- a/pkgs/applications/blockchains/neutron/default.nix
+++ b/pkgs/applications/blockchains/neutron/default.nix
@@ -32,19 +32,12 @@
   ];
 
   meta = with lib; {
-    description = "Neutron node";
+    description = "Neutron's node manager";
 
     longDescription = ''
-      Neutron node to interact with neutron blockchain
+      neutrond is a tool to interact with Neutron blockchain
     '';
 
     homepage = "https://github.com/neutron-org/neutron";
-
-    license = licenses.asl20; # Apache license
-
-    maintainers = with maintainers; [
-      pr0n00gler
-      foxpy
-    ];
   };
-}
+}
\ No newline at end of file
