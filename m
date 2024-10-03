From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arcan: 0.6.3 -> 0.6.3.3
Date: Thu, 03 Oct 2024 20:37:05 +0000
Message-ID: <346240.patch.ef7d970a8b96@nixpkgs.nixlore.dev>
In-Reply-To: <346240@nixpkgs.nixlore.dev>
References: <346240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346240/commits/ef7d970a8b969792cac1bd25c76dcd60575a615d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcan/sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/arcan/sources.nix b/pkgs/by-name/ar/arcan/sources.nix
index 6701021eb6b4..01f800a4aa4b 100644
--- a/pkgs/by-name/ar/arcan/sources.nix
+++ b/pkgs/by-name/ar/arcan/sources.nix
@@ -6,13 +6,13 @@
   letoram-arcan = let
     self = {
       pname = "arcan";
-      version = "0.6.3";
+      version = "0.6.3.3";
 
       src = fetchFromGitHub {
         owner = "letoram";
         repo = "arcan";
         rev = self.version;
-        hash = "sha256-ZSKOkNrFa2QgmXmmXnLkB1pehmVJbEFVeNs43Z2DSKo=";
+        hash = "sha256-YH3VGU3gSR5gqHnAlA2vrzU8vasKd0hOpc+2ludnV+Y=";
       };
     };
   in
