From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] nixos/rtl-sdr: adopt
Date: Thu, 30 Jan 2025 22:44:51 +0000
Message-ID: <378144.patch.204c6b5d8f73@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/204c6b5d8f738c857929ede99b4fe93d90ee4314
X-GitHub-Login: coat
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
