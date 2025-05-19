From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] nixos/modules/services/x11/window-managers: included new file sxwm.nix
Date: Mon, 19 May 2025 12:09:44 +0000
Message-ID: <408696.patch.5441fad0c4e6@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/5441fad0c4e6bdc82d110795b6e135098e03200e
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
index e54a9bd1cfa8..b37a876e3ea4 100644
--- a/nixos/modules/services/x11/window-managers/default.nix
+++ b/nixos/modules/services/x11/window-managers/default.nix
@@ -40,6 +40,7 @@ in
     ./smallwm.nix
     ./stumpwm.nix
     ./spectrwm.nix
+    ./sxwm.nix
     ./tinywm.nix
     ./twm.nix
     ./windowmaker.nix
