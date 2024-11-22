From: "Saber Dhaouadi" <dhaouadis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update ec2-amis.nix
Date: Fri, 22 Nov 2024 12:58:29 +0000
Message-ID: <358131.patch.6f7fedb144eb@nixpkgs.nixlore.dev>
In-Reply-To: <358131@nixpkgs.nixlore.dev>
References: <358131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358131/commits/6f7fedb144ebd74728c4ec02317fc5d55fbd93a0
X-GitHub-Login: saberdhaouadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/ec2-amis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/ec2-amis.nix b/nixos/modules/virtualisation/ec2-amis.nix
index e3c38bf5fea3..698c2dcea6ad 100644
--- a/nixos/modules/virtualisation/ec2-amis.nix
+++ b/nixos/modules/virtualisation/ec2-amis.nix
@@ -241,7 +241,7 @@ let self = {
   "17.09".ap-south-1.hvm-ebs = "ami-4e376021";
 
   # 18.03.132946.1caae7247b8
-  "18.03".eu-west-1.hvm-ebs = "ami-04d968399b393dc45";
+  "18.03".eu-west-1.hvm-ebs = "ami-09a67978a76003899";
   "18.03".eu-west-2.hvm-ebs = "ami-64f31903";
   "18.03".eu-west-3.hvm-ebs = "ami-5a8d3d27";
   "18.03".eu-central-1.hvm-ebs = "ami-09faf9e2";
