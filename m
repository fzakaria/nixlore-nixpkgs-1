From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <62813600+Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.ntfy: Add baksa to maintainers
Date: Fri, 06 Jun 2025 14:51:56 +0000
Message-ID: <414536.patch.8d0e54a6a1dd@nixpkgs.nixlore.dev>
In-Reply-To: <414536@nixpkgs.nixlore.dev>
References: <414536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414536/commits/8d0e54a6a1dda22c2a84c4d3cb0401c78ba93d79
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/ntfy/package.nix        | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
index cbe51a92e7d4..689fc37c9417 100644
--- a/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ntfy/package.nix
@@ -24,7 +24,10 @@ buildHomeAssistantComponent rec {
   meta = with lib; {
     description = "Send notifications with ntfy.sh and selfhosted ntfy-servers";
     homepage = "https://github.com/hbrennhaeuser/homeassistant_integration_ntfy";
-    maintainers = with maintainers; [ koral ];
+    maintainers = with maintainers; [
+      koral
+      baksa
+    ];
     license = licenses.gpl3;
   };
 }
