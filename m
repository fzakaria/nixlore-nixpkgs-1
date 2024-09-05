From: "xd50more" <xd50more@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] actually remove whitespace
Date: Thu, 05 Sep 2024 15:17:32 +0000
Message-ID: <339827.patch.d414c08b0570@nixpkgs.nixlore.dev>
In-Reply-To: <339827@nixpkgs.nixlore.dev>
References: <339827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339827/commits/d414c08b05709402549cf07e4996949706b21ecb
X-GitHub-Login: xd50more
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/dolphin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/dolphin/default.nix b/pkgs/kde/gear/dolphin/default.nix
index 8b5147416d37..779f79d12877 100644
--- a/pkgs/kde/gear/dolphin/default.nix
+++ b/pkgs/kde/gear/dolphin/default.nix
@@ -4,6 +4,6 @@
 }:
 mkKdeDerivation {
   pname = "dolphin";
-  
+
   extraBuildInputs = [qtsvg];
 }
