From: "Paul Nicholson" <brenix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: 1.28.3 -> 1.28.4
Date: Mon, 11 Dec 2023 01:27:18 +0000
Message-ID: <273458.patch.4b75ff6bc962@nixpkgs.nixlore.dev>
In-Reply-To: <273458@nixpkgs.nixlore.dev>
References: <273458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273458/commits/4b75ff6bc9625f402d6dde4c9fcb4d3e64eb73fd
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/k3s/1_28/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/1_28/versions.nix b/pkgs/applications/networking/cluster/k3s/1_28/versions.nix
index 960a5b2ad846..fc868e869842 100644
--- a/pkgs/applications/networking/cluster/k3s/1_28/versions.nix
+++ b/pkgs/applications/networking/cluster/k3s/1_28/versions.nix
@@ -1,8 +1,8 @@
 {
-  k3sVersion = "1.28.3+k3s2";
-  k3sCommit = "bbafb86e91ae3682a1811119d136203957df9061";
-  k3sRepoSha256 = "0vbkz8p6bf32lg4n3p5prbghi0wm30nsj6wfmyqacxzzmllqynyk";
-  k3sVendorHash = "sha256-DHj2rFc/ZX22uvr3HuZr0EvM2gbZSndPtNa5FYqv08o=";
+  k3sVersion = "1.28.4+k3s2";
+  k3sCommit = "6ba6c1b65f9483a5eb3657206ca58c9a7464ad9d";
+  k3sRepoSha256 = "0ba04zyw20ica90qyj2laddw7g0i8213bdiy4sgmb4i3hkbw8567";
+  k3sVendorHash = "sha256-9a5BGirH4oHNp91ok+jw5b6EljZmtifZTfU6nTFSGKs=";
   chartVersions = import ./chart-versions.nix;
   k3sRootVersion = "0.12.2";
   k3sRootSha256 = "1gjynvr350qni5mskgm7pcc7alss4gms4jmkiv453vs8mmma9c9k";
