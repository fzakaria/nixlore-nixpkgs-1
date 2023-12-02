From: "Arjun31415" <arjunp0710@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-dekstop-beta: 6.40.0-beta.2 -> 6.41.0-beta.1 https://github.com/signalapp/Signal-Desktop/releases/tag/v6.41.0-beta.1
Date: Sat, 02 Dec 2023 03:32:49 +0000
Message-ID: <271588.patch.ada3f97b19a9@nixpkgs.nixlore.dev>
In-Reply-To: <271588@nixpkgs.nixlore.dev>
References: <271588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271588/commits/ada3f97b19a94c228ea47c2730a4a8f829834c73
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/signal-desktop/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index c545ac79a242..0da24b342d90 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -6,7 +6,7 @@
   };
   signal-desktop-beta = {
     dir = "Signal Beta";
-    version = "6.40.0-beta.2";
-    hash = "sha256-pfedkxbZ25DFgz+/N7ZEb9LwKrHuoMM+Zi+Tc21QPsg=";
+    version = "6.41.0-beta.1";
+    hash = "sha256-XKHR9vhqRMuAatyTtnLFvVmTOs+4OR5At0VQUFIBX3Q=";
   };
 }
