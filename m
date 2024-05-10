From: "Winston R. Milling" <Winston@Milli.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] k3s: Add wrmilling as maintainer
Date: Fri, 10 May 2024 20:39:36 +0000
Message-ID: <310671.patch.5ceb5e9964d8@nixpkgs.nixlore.dev>
In-Reply-To: <310671@nixpkgs.nixlore.dev>
References: <310671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310671/commits/5ceb5e9964d8fe77daaf640af9893ac8da0d2a17
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index 44910857c3e4..cb8c0bf5bd62 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -91,7 +91,7 @@ let
     description = "A lightweight Kubernetes distribution";
     license = licenses.asl20;
     homepage = "https://k3s.io";
-    maintainers = with maintainers; [ euank mic92 superherointj yajo ];
+    maintainers = with maintainers; [ euank mic92 superherointj yajo wrmilling ];
     platforms = platforms.linux;
 
     # resolves collisions with other installations of kubectl, crictl, ctr
