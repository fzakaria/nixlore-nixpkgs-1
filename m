From: "Nicolas Patry" <patry.nicolas@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update the release.
Date: Sun, 23 Feb 2025 17:24:12 +0000
Message-ID: <384560.patch.3243eed5a295@nixpkgs.nixlore.dev>
In-Reply-To: <384560@nixpkgs.nixlore.dev>
References: <384560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384560/commits/3243eed5a295c374799f5ce9779420bea1b57c4f
X-GitHub-Login: Narsil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cudatoolkit/releases.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/cuda-modules/cudatoolkit/releases.nix b/pkgs/development/cuda-modules/cudatoolkit/releases.nix
index 075e74e58316..9f3b818fdba7 100644
--- a/pkgs/development/cuda-modules/cudatoolkit/releases.nix
+++ b/pkgs/development/cuda-modules/cudatoolkit/releases.nix
@@ -111,10 +111,4 @@
     url = "https://developer.download.nvidia.com/compute/cuda/12.8.0/local_installers/cuda_12.8.0_570.86.10_linux.run";
     sha256 = "sha256-YQhn3NbZTE42xJJPHQG52yjsCBZOivbHZPIbhCAGlfg=";
   };
-
-  "12.8" = {
-    version = "12.8.0";
-    url = "https://developer.download.nvidia.com/compute/cuda/12.8.0/local_installers/cuda_12.8.0_570.86.10_linux.run";
-    sha256 = "sha256-fBP6zjr2TW4WSNbjEB0xyBEedHFDrLAHfZc8FpCCBCI=";
-  };
 }
