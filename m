From: "Daniel Sampliner" <samplinerD@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] skawarePackages.mdevd: 0.1.6.4 -> 0.1.7.0
Date: Tue, 27 May 2025 22:47:16 +0000
Message-ID: <411560.patch.ac5ce3939f6e@nixpkgs.nixlore.dev>
In-Reply-To: <411560@nixpkgs.nixlore.dev>
References: <411560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411560/commits/ac5ce3939f6eed049592b129e7ae4c76ab36686a
X-GitHub-Login: daniel-sampliner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/mdevd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/skaware-packages/mdevd/default.nix b/pkgs/development/skaware-packages/mdevd/default.nix
index 0fd5107e179d..6dca12f32222 100644
--- a/pkgs/development/skaware-packages/mdevd/default.nix
+++ b/pkgs/development/skaware-packages/mdevd/default.nix
@@ -6,8 +6,8 @@
 
 skawarePackages.buildPackage {
   pname = "mdevd";
-  version = "0.1.6.4";
-  sha256 = "c1jOUwtrm++3FeSBkJgem2mhLMqFhRnm0uS0bqt+JHA=";
+  version = "0.1.7.0";
+  sha256 = "sha256-7JZu7DmHnzPHhTQzcwIcRPiHyDagj8rx1jQS472/yjI=";
 
   description = "mdev-compatible Linux hotplug manager daemon";
   platforms = lib.platforms.linux;
