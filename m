From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] lib/systems: remove unused `linux-kernel.Major` field
Date: Wed, 25 Jun 2025 14:28:40 +0000
Message-ID: <419895.patch.97decf697152@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895/commits/97decf697152c6f5795ac923dfa1fd8c1cabaa6f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 3fb99b456313..98985f532896 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -306,7 +306,6 @@ rec {
   armv7l-hf-multiplatform = {
     linux-kernel = {
       name = "armv7l-hf-multiplatform";
-      Major = "2.6"; # Using "2.6" enables 2.6 kernel syscalls in glibc.
       baseConfig = "defconfig";
       DTB = true;
       autoModules = true;
