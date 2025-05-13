From: "Pop" <gm@miao.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: typo
Date: Tue, 13 May 2025 18:54:32 +0000
Message-ID: <406819.patch.4b25a1921201@nixpkgs.nixlore.dev>
In-Reply-To: <406819@nixpkgs.nixlore.dev>
References: <406819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406819/commits/4b25a1921201d9b8f7f5979ca0b4064f61fa98ef
X-GitHub-Login: George-Miao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
