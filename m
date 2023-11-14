From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/state: note about nixos-install
Date: Tue, 14 Nov 2023 05:13:30 +0000
Message-ID: <267365.patch.de89803e3a5a@nixpkgs.nixlore.dev>
In-Reply-To: <267365@nixpkgs.nixlore.dev>
References: <267365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267365/commits/de89803e3a5a36d7a8d5a4fa6c605381f95dae36
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/state/requirements.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/state/requirements.md b/nixos/state/requirements.md
index c27fe6502732..b88cd847b566 100644
--- a/nixos/state/requirements.md
+++ b/nixos/state/requirements.md
@@ -143,6 +143,10 @@ What could be done from `switch-boot` (e.g.)?
 - interactively guide the user through resolution choices for
   individual service migrations
   - or confirm actions before they are applied
+ 
+### `nixos-install` could just be a different set of state changes, implemented by a core module
+- let user set root password
+- initialize boot loader / firmware
 
 ### State management by reinforcing and generalizing the existing one (reifying)
 
