From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] fish: remove unneeded config from test, this was fixed in nixpkgs
Date: Sat, 21 Dec 2024 22:38:55 +0000
Message-ID: <367229.patch.f79e11adb99d@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229/commits/f79e11adb99d756a3390509916629342aae4415f
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fish.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
index 5a0c4143a4ca..99587a58e965 100644
--- a/nixos/tests/fish.nix
+++ b/nixos/tests/fish.nix
@@ -12,8 +12,6 @@ import ./make-test-python.nix (
           coreutils
           procps # kill collides with coreutils' to test https://github.com/NixOS/nixpkgs/issues/56432
         ];
-        # TODO: remove if/when #267880 is merged and this is a default
-        services.logrotate.enable = false;
       };
 
     testScript = ''
