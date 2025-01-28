From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rtl-sdr: adopt
Date: Tue, 28 Jan 2025 19:12:08 +0000
Message-ID: <377612.patch.572d780fbe2d@nixpkgs.nixlore.dev>
In-Reply-To: <377612@nixpkgs.nixlore.dev>
References: <377612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377612/commits/572d780fbe2d4c3a4214969209445ce113a7c249
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/rtl-sdr.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/hardware/rtl-sdr.nix b/nixos/modules/hardware/rtl-sdr.nix
index 28b4c89963ca..7124d7e4280a 100644
--- a/nixos/modules/hardware/rtl-sdr.nix
+++ b/nixos/modules/hardware/rtl-sdr.nix
@@ -32,4 +32,6 @@ in
     environment.systemPackages = [ cfg.package ];
     users.groups.plugdev = { };
   };
+
+  meta.maintainers = with lib.maintainers; [ pandapip1 ];
 }
