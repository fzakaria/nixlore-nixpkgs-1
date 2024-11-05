From: "Bruno Rodrigues" <bruno.rodrigues@mesr.etat.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.OpenCL: fix build
Date: Tue, 05 Nov 2024 10:39:36 +0000
Message-ID: <353790.patch.c8b3472f1c59@nixpkgs.nixlore.dev>
In-Reply-To: <353790@nixpkgs.nixlore.dev>
References: <353790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353790/commits/c8b3472f1c59dcda1072a6a8cda7f77d34d7469a
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4689a1e95ac3..a1e676c36175 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -670,6 +670,7 @@ let
     Cairo = [ pkgs.pkg-config ];
     CLVTools = [ pkgs.gsl ];
     excursions = [ pkgs.gsl ];
+    OpenCL = with pkgs; [ opencl-clhpp ocl-icd ];
     gpuMagic = [ pkgs.ocl-icd ];
     JMcmprsk = [ pkgs.gsl ];
     KSgeneral = [ pkgs.fftw.dev ];
