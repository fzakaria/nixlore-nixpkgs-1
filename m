From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccemux: mark broken (download fails hash validation)
Date: Tue, 05 Dec 2023 05:50:33 +0000
Message-ID: <272193.patch.7c16ebe6fd7b@nixpkgs.nixlore.dev>
In-Reply-To: <272193@nixpkgs.nixlore.dev>
References: <272193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272193/commits/7c16ebe6fd7bdb327fb6e520adca5a3caaf98c65
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/ccemux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/emulators/ccemux/default.nix b/pkgs/applications/emulators/ccemux/default.nix
index 15fb0f88593f..d0a1429e6d3a 100644
--- a/pkgs/applications/emulators/ccemux/default.nix
+++ b/pkgs/applications/emulators/ccemux/default.nix
@@ -64,5 +64,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.mit;
     maintainers = with maintainers; [ CrazedProgrammer viluon ];
+    broken = true; # download of CCEmuX-cct.jar fails hash validation
   };
 }
