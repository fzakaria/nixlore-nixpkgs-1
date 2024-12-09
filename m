From: "Kaindl Network" <82705244+kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Update earlyoom.nix
Date: Mon, 09 Dec 2024 14:48:05 +0000
Message-ID: <363597.patch.46439d2559f6@nixpkgs.nixlore.dev>
In-Reply-To: <363597@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597/commits/46439d2559f69db78f7898766cab75ca3e3b997d
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed trailing space
---
 nixos/modules/services/system/earlyoom.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
index debc0b7972fd..45f1074b0031 100644
--- a/nixos/modules/services/system/earlyoom.nix
+++ b/nixos/modules/services/system/earlyoom.nix
@@ -167,7 +167,7 @@ in
       ++ optionals cfg.enableNotifications [ "-n" ]
       ++ optionals (cfg.killHook != null) [ "-N ${escapeShellArg cfg.killHook}" ]
       ++ cfg.extraArgs);
-  
+
       AmbientCapabilities =  [
         "CAP_KILL"
         "CAP_IPC_LOCK"
