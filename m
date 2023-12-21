From: "hoppla20" <privat@vincentcui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update pki.nix
Date: Thu, 21 Dec 2023 20:42:51 +0000
Message-ID: <275891.patch.b6e515fa0ef2@nixpkgs.nixlore.dev>
In-Reply-To: <275891@nixpkgs.nixlore.dev>
References: <275891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275891/commits/b6e515fa0ef21744dd63c54781768de2d586a12a
X-GitHub-Login: hoppla20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/pki.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index 35151ebd6bd7..4573d9ec2137 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -220,7 +220,6 @@ in
             inherit (cert) action;
             authority = {
               inherit remote;
-              file.path = cert.caCert;
               root_ca = cert.caCert;
               profile = "default";
               auth_key_file = certmgrAPITokenPath;
