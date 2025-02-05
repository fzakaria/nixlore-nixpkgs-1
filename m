From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-cuda: Add vLLM
Date: Wed, 05 Feb 2025 23:28:33 +0000
Message-ID: <379715.patch.b52d7f9a5f9e@nixpkgs.nixlore.dev>
In-Reply-To: <379715@nixpkgs.nixlore.dev>
References: <379715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379715/commits/b52d7f9a5f9e6c465b88c325703c29d4d5dd52c5
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index e04a1f4a2ab8..0c00d73e750e 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -158,6 +158,7 @@ let
         transformers = linux;
         ttstokenizer = linux;
         vidstab = linux;
+        vllm = linux;
       };
     }
     // (lib.genAttrs packageSets evalPackageSet);
