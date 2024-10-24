From: "Jess" <jess@jessie.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: update libudev dependency for built-in browser
Date: Thu, 24 Oct 2024 14:46:48 +0000
Message-ID: <350961.patch.c461cca57db1@nixpkgs.nixlore.dev>
In-Reply-To: <350961@nixpkgs.nixlore.dev>
References: <350961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350961/commits/c461cca57db1dcbe51ff59cf2cd529b6b7768637
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/burpsuite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index 45205721c4c8..0f2930f8fabf 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -70,7 +70,7 @@ buildFHSEnv {
       jython
       libcanberra-gtk3
       libdrm
-      libudev0-shim
+      udev
       libxkbcommon
       mesa
       nspr
