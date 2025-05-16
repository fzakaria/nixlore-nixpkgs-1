From: "saberdhaouadi" <dhaouadis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adding a private nixos ami version 19.09
Date: Fri, 16 May 2025 17:07:01 +0000
Message-ID: <407677.patch.42e506030bab@nixpkgs.nixlore.dev>
In-Reply-To: <407677@nixpkgs.nixlore.dev>
References: <407677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407677/commits/42e506030bab6ff22369d28b3836a51cda5fc2f7
X-GitHub-Login: saberdhaouadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/ec2-amis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/ec2-amis.nix b/nixos/modules/virtualisation/ec2-amis.nix
index 3b4e55d39d7b..a2ad3fcd779d 100644
--- a/nixos/modules/virtualisation/ec2-amis.nix
+++ b/nixos/modules/virtualisation/ec2-amis.nix
@@ -292,7 +292,7 @@ let self = {
   "19.03".ap-south-1.hvm-ebs = "ami-0303deb1b5890f878";
 
   # 19.09.981.205691b7cbe
-  "19.09".eu-west-1.hvm-ebs = "ami-0ebd3156e21e9642f";
+  "19.09".eu-west-1.hvm-ebs = "ami-049e47d6f9694156c";
   "19.09".eu-west-2.hvm-ebs = "ami-02a2b5480a79084b7";
   "19.09".eu-west-3.hvm-ebs = "ami-09aa175c7588734f7";
   "19.09".eu-central-1.hvm-ebs = "ami-00a7fafd7e237a330";
