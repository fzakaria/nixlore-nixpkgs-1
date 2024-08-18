From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs.firefox.preferencesStatus: link in doc to .preferences
Date: Sun, 18 Aug 2024 11:14:29 +0000
Message-ID: <335581.patch.a2cbe01a2625@nixpkgs.nixlore.dev>
In-Reply-To: <335581@nixpkgs.nixlore.dev>
References: <335581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335581/commits/a2cbe01a2625e90678574769ff73752fa2d9e651
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firefox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
index 7521708fa94f..42f58326948e 100644
--- a/nixos/modules/programs/firefox.nix
+++ b/nixos/modules/programs/firefox.nix
@@ -115,7 +115,7 @@ in
       type = lib.types.enum [ "default" "locked" "user" "clear" ];
       default = "locked";
       description = ''
-        The status of `firefox.preferences`.
+        The status of {option}`programs.firefox.preferences`.
 
         `status` can assume the following values:
         - `"default"`: Preferences appear as default.
