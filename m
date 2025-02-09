From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! home-assistant-custom-modules.battery_notes: init at 2.8.3
Date: Sun, 09 Feb 2025 09:15:31 +0000
Message-ID: <380571.patch.c93e75af611f@nixpkgs.nixlore.dev>
In-Reply-To: <380571@nixpkgs.nixlore.dev>
References: <380571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380571/commits/c93e75af611f4527cd9191ffb92d83a9507a3a5d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/battery_notes/package.nix   | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
index e7b22a47b713..0dd859757f7f 100644
--- a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
@@ -33,4 +33,3 @@ buildHomeAssistantComponent rec {
     license = lib.licenses.mit;
   };
 }
-
