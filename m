From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/66] nixos/supergfxd: fix documentation link formatting
Date: Wed, 12 Feb 2025 19:20:36 +0000
Message-ID: <381524.patch.e8aaa4883d08@nixpkgs.nixlore.dev>
In-Reply-To: <381524@nixpkgs.nixlore.dev>
References: <381524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381524/commits/e8aaa4883d08d43ef1492289638b5d4c0d3b75bb
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/supergfxd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/supergfxd.nix b/nixos/modules/services/hardware/supergfxd.nix
index dd571b4fa546..136b78d0f77b 100644
--- a/nixos/modules/services/hardware/supergfxd.nix
+++ b/nixos/modules/services/hardware/supergfxd.nix
@@ -19,7 +19,7 @@ in
         default = null;
         description = ''
           The content of /etc/supergfxd.conf.
-          See https://gitlab.com/asus-linux/supergfxctl/#config-options-etcsupergfxdconf.
+          See <https://gitlab.com/asus-linux/supergfxctl/#config-options-etcsupergfxdconf>.
         '';
       };
     };
