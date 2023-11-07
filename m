From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] cudaPackages_12_2.cuda-samples: init at 12.2
Date: Tue, 07 Nov 2023 18:25:53 +0000
Message-ID: <266115.patch.3441e3d32eab@nixpkgs.nixlore.dev>
In-Reply-To: <266115@nixpkgs.nixlore.dev>
References: <266115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266115/commits/3441e3d32eab0e50a4fd3ea1bc7cb8a0190f21dc
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cuda/cuda-samples/extension.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/test/cuda/cuda-samples/extension.nix b/pkgs/test/cuda/cuda-samples/extension.nix
index 1878f3e0d733..6dace2085b41 100644
--- a/pkgs/test/cuda/cuda-samples/extension.nix
+++ b/pkgs/test/cuda/cuda-samples/extension.nix
@@ -15,6 +15,7 @@ final: prev: let
     "11.8" = "sha256-7+1P8+wqTKUGbCUBXGMDO9PkxYr2+PLDx9W2hXtXbuc=";
     "12.0" = "sha256-Lj2kbdVFrJo5xPYPMiE4BS7Z8gpU5JLKXVJhZABUe/g=";
     "12.1" = "sha256-xE0luOMq46zVsIEWwK4xjLs7NorcTIi9gbfZPVjIlqo=";
+    "12.2" = "sha256-pOy0qfDjA/Nr0T9PNKKefK/63gQnJV2MQsN2g3S2yng=";
   }.${prev.cudaVersion};
 
 in {
