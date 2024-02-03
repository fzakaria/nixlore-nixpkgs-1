From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s_1_29: 1.29.0+k3s1 -> 1.29.1+k3s1
Date: Sat, 03 Feb 2024 14:51:19 +0000
Message-ID: <286072.patch.6e897e4a4abc@nixpkgs.nixlore.dev>
In-Reply-To: <286072@nixpkgs.nixlore.dev>
References: <286072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286072/commits/6e897e4a4abccf44c7f9d7694d747c576c05b4d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/k3s/1_29/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_29/versions.nix b/pkgs/applications/networking/cluster/k3s/1_29/versions.nix
index 00bc1476306d..402fdc982d66 100644
--- a/pkgs/applications/networking/cluster/k3s/1_29/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_29/versions.nix
@@ -1,8 +1,8 @@
 {
-  k3sVersion = "1.29.0+k3s1";
-  k3sCommit = "3190a5faa28d7a0d428c756d67adcab7eb11e6a5";
-  k3sRepoSha256 = "1g75a7kz9nnv0vagzhggkw0zqigykimdwsmibgssa8vyjpg7idda";
-  k3sVendorHash = "sha256-iHmPVjYR/ZLH9UZ5yNEApyuGQsEwtxVbQw7Pu7WrpaQ=";
+  k3sVersion = "1.29.1+k3s1";
+  k3sCommit = "6d77b7a9204ebe40c53425ce4bc82c1df456e911";
+  k3sRepoSha256 = "0x9ahb2b8l1gskrw6nwwylblsi6rv11ivxlrplmcjjg4jxv9xc6m";
+  k3sVendorHash = "sha256-jKNew4vSqR2kO6LtG0dn+8bdXg8vOnQ56HJMLsmOKSE=";
   chartVersions = import ./chart-versions.nix;
   k3sRootVersion = "0.12.2";
   k3sRootSha256 = "1gjynvr350qni5mskgm7pcc7alss4gms4jmkiv453vs8mmma9c9k";
