From: "Pop" <gm@miao.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] netbird: fix typo in warning message (#406819)
Date: Sun, 25 May 2025 10:00:32 +0000
Message-ID: <410753.patch.298a25eeec51@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/298a25eeec515b733146f2e6c174eb0cdf8d40e1
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 017276a4aa686d92e142f14f7dad42d3d2ca8535)
---
 nixos/modules/services/networking/netbird/dashboard.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/netbird/dashboard.nix b/nixos/modules/services/networking/netbird/dashboard.nix
index 788b724231be..8d1cbe7f6de1 100644
--- a/nixos/modules/services/networking/netbird/dashboard.nix
+++ b/nixos/modules/services/networking/netbird/dashboard.nix
@@ -87,7 +87,7 @@ in
     assertions = [
       {
         assertion = hasAttr "AUTH_AUTHORITY" cfg.settings;
-        message = "The setting AUTH_AUTHORITY is required for the dasboard to function.";
+        message = "The setting AUTH_AUTHORITY is required for the dashboard to function.";
       }
     ];
 
