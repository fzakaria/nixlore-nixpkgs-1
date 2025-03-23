From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] workflows/manual-nixos-v2: fix upload action
Date: Sun, 23 Mar 2025 12:14:06 +0000
Message-ID: <392360.patch.6c7c71b6b6df@nixpkgs.nixlore.dev>
In-Reply-To: <392360@nixpkgs.nixlore.dev>
References: <392360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392360/commits/6c7c71b6b6df6ac13d73a7f06662e4f694c739a1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/manual-nixos-v2.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
index 2681ee4ac488..fcd70d1b594f 100644
--- a/.github/workflows/manual-nixos-v2.yml
+++ b/.github/workflows/manual-nixos-v2.yml
@@ -43,7 +43,7 @@ jobs:
           nix-build --option restrict-eval true nixos/release.nix -A manual.aarch64-linux -o result-aarch64-linux
 
       - name: Upload NixOS manual
-        uses: actions/upload-artifact@3850ca5b6c832f17a0f754f6293181ebbf4e161d # v3.2.5
+        uses: actions/upload-artifact@4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1 # v4.6.1
         with:
           name: nixos-manual-result
           path: result-**
