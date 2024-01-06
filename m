From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] fixup! nvidiaCtkPackages: init
Date: Sat, 06 Jan 2024 21:32:33 +0000
Message-ID: <279235.patch.6600f83f04b6@nixpkgs.nixlore.dev>
In-Reply-To: <279235@nixpkgs.nixlore.dev>
References: <279235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279235/commits/6600f83f04b65086296b1e1184fd5daa3b848721
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/nvidia-container-toolkit/packages.nix        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix b/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix
index ebc4c1c4e8c7..66dd0dced1f3 100644
--- a/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix
+++ b/pkgs/applications/virtualization/nvidia-container-toolkit/packages.nix
@@ -29,7 +29,7 @@ lib.makeScope newScope (
       paths = [
         libnvidia-container
         self.nvidia-docker-unwrapped
-        self.nvidia-container-toolkit
+        self.nvidia-container-toolkit-docker
       ];
     };
     nvidia-docker-unwrapped = self.callPackage ../nvidia-docker { };
