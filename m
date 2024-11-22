From: "Saber Dhaouadi" <dhaouadis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update ec2-amis.nix
Date: Fri, 22 Nov 2024 12:58:28 +0000
Message-ID: <358131.patch.d55076b135f2@nixpkgs.nixlore.dev>
In-Reply-To: <358131@nixpkgs.nixlore.dev>
References: <358131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358131/commits/d55076b135f2e9be08f1d34fd55c13dfea6d5890
X-GitHub-Login: saberdhaouadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/ec2-amis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/ec2-amis.nix b/nixos/modules/virtualisation/ec2-amis.nix
index 76facac39fc6..e3c38bf5fea3 100644
--- a/nixos/modules/virtualisation/ec2-amis.nix
+++ b/nixos/modules/virtualisation/ec2-amis.nix
@@ -241,7 +241,7 @@ let self = {
   "17.09".ap-south-1.hvm-ebs = "ami-4e376021";
 
   # 18.03.132946.1caae7247b8
-  "18.03".eu-west-1.hvm-ebs = "ami-065c46ec";
+  "18.03".eu-west-1.hvm-ebs = "ami-04d968399b393dc45";
   "18.03".eu-west-2.hvm-ebs = "ami-64f31903";
   "18.03".eu-west-3.hvm-ebs = "ami-5a8d3d27";
   "18.03".eu-central-1.hvm-ebs = "ami-09faf9e2";
