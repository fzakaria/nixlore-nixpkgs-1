From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mox: add ngi team
Date: Mon, 07 Jul 2025 09:40:20 +0000
Message-ID: <423158.patch.09388f9aa4f6@nixpkgs.nixlore.dev>
In-Reply-To: <423158@nixpkgs.nixlore.dev>
References: <423158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423158/commits/09388f9aa4f6147387c033243073d66f221c2d07
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mox/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index 69fdf396f202..a223f42d2634 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -36,5 +36,6 @@ buildGoModule (finalAttrs: {
       dit7ya
       kotatsuyaki
     ];
+    teams = with lib.teams; [ ngi ];
   };
 })
