From: "Saber Dhaouadi" <dhaouadis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update ec2-amis.nix
Date: Fri, 22 Nov 2024 12:58:30 +0000
Message-ID: <358131.patch.7c4de2a75164@nixpkgs.nixlore.dev>
In-Reply-To: <358131@nixpkgs.nixlore.dev>
References: <358131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358131/commits/7c4de2a75164795c4faf03d18c14731d8f076759
X-GitHub-Login: saberdhaouadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/ec2-amis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/ec2-amis.nix b/nixos/modules/virtualisation/ec2-amis.nix
index 698c2dcea6ad..679c315a8da0 100644
--- a/nixos/modules/virtualisation/ec2-amis.nix
+++ b/nixos/modules/virtualisation/ec2-amis.nix
@@ -241,7 +241,7 @@ let self = {
   "17.09".ap-south-1.hvm-ebs = "ami-4e376021";
 
   # 18.03.132946.1caae7247b8
-  "18.03".eu-west-1.hvm-ebs = "ami-09a67978a76003899";
+  "18.03".eu-west-1.hvm-ebs = "ami-0e7d1823ac80520e6";
   "18.03".eu-west-2.hvm-ebs = "ami-64f31903";
   "18.03".eu-west-3.hvm-ebs = "ami-5a8d3d27";
   "18.03".eu-central-1.hvm-ebs = "ami-09faf9e2";
