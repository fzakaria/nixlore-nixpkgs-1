From: "Matt Wittmann" <mwittmann@relaytx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.cuda_sanitizer_api: add override
Date: Wed, 05 Feb 2025 20:19:21 +0000
Message-ID: <379695.patch.da7074e3496c@nixpkgs.nixlore.dev>
In-Reply-To: <379695@nixpkgs.nixlore.dev>
References: <379695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379695/commits/da7074e3496c8770da38fa4deb95f940f2325bb5
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/cuda/overrides.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 1302fb4f305b..afe37accd7a1 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -260,6 +260,8 @@ filterAndCreateOverrides {
       ];
     };
 
+  cuda_sanitizer_api = _: _: { outputs = [ "out" ]; };
+
   nsight_compute =
     {
       lib,
