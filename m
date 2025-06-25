From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] lib/systems: remove redundant conditional
Date: Wed, 25 Jun 2025 14:28:38 +0000
Message-ID: <419895.patch.eafcabbf4529@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895/commits/eafcabbf4529cae31791573c03efa9a84e96b439
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 9c9010b9fb46..1082737d4353 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -631,8 +631,6 @@ rec {
     else if platform.parsed.cpu == lib.systems.parse.cpuTypes.powerpc64le then
       powernv
 
-    else if platform.isLoongArch64 then
-      loongarch64-multiplatform
     else
       { };
 }
