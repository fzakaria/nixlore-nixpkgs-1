From: "Sanskarzz" <sanskar.gur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sha256 updated to hash
Date: Tue, 27 Feb 2024 17:36:16 +0000
Message-ID: <291892.patch.e8a72d3c6663@nixpkgs.nixlore.dev>
In-Reply-To: <291892@nixpkgs.nixlore.dev>
References: <291892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291892/commits/e8a72d3c6663f251ede8f9acd70c30c1a9ea23c6
X-GitHub-Login: Sanskarzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sanskarzz <sanskar.gur@gmail.com>
---
 .../networking/cluster/kyverno-chainsaw/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
index 3f3f8d09506d..f350b42568bd 100644
--- a/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
+++ b/pkgs/applications/networking/cluster/kyverno-chainsaw/default.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
     owner = "kyverno";
     repo = "chainsaw";
     rev = "v${version}";
-    sha256 = "sha256-14swkcv70qn1ka0pb3za9a4r15shm1aw93by2k3b1kx3qdar1bcs";
+    hash = "sha256-14swkcv70qn1ka0pb3za9a4r15shm1aw93by2k3b1kx3qdar1bcs";
   };
 
   vendorHash = "sha256-466ad9e33cfd22ba799db99b21ab23d4";
