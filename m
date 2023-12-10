From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Fixed license type
Date: Sun, 10 Dec 2023 01:07:41 +0000
Message-ID: <273241.patch.9878ab3d8115@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/9878ab3d8115fc3ebaa7396c2817fb70c580d2d2
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/sysbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/sysbox/default.nix b/pkgs/applications/virtualization/sysbox/default.nix
index c475aa31832f..f68f9b3a61ad 100644
--- a/pkgs/applications/virtualization/sysbox/default.nix
+++ b/pkgs/applications/virtualization/sysbox/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/nestybox/sysbox";
     description = "An open-source, next-generation 'runc' that empowers rootless containers to run workloads such as Systemd, Docker, Kubernetes, just like VMs.";
-    license = licenses.apache;
+    license = licenses.asl20;
     maintainers = with maintainers; [ juliosueiras ];
   };
 }
