From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] cilium-cli: add superherointj as maintainer
Date: Fri, 02 May 2025 15:13:27 +0000
Message-ID: <403649.patch.0f2c1c018838@nixpkgs.nixlore.dev>
In-Reply-To: <403649@nixpkgs.nixlore.dev>
References: <403649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403649/commits/0f2c1c018838623d682580b0c00361cd47161940
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cilium-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ci/cilium-cli/package.nix b/pkgs/by-name/ci/cilium-cli/package.nix
index c2630a055d44..71ec4939976d 100644
--- a/pkgs/by-name/ci/cilium-cli/package.nix
+++ b/pkgs/by-name/ci/cilium-cli/package.nix
@@ -56,6 +56,7 @@ buildGoModule rec {
       bryanasdev000
       humancalico
       qjoly
+      superherointj
     ];
     mainProgram = "cilium";
   };
