From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pubnub: update license
Date: Sun, 04 Aug 2024 20:36:18 +0000
Message-ID: <332328.patch.889cfb698a12@nixpkgs.nixlore.dev>
In-Reply-To: <332328@nixpkgs.nixlore.dev>
References: <332328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332328/commits/889cfb698a124dcf2cfbbedcc7714f34e9c06e03
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched from MIT to their own license

PubNub Software Development Kit License Agreement
https://github.com/pubnub/python/blob/master/LICENSE
---
 pkgs/development/python-modules/pubnub/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pubnub/default.nix b/pkgs/development/python-modules/pubnub/default.nix
index 868926ba95f1..3f027199af4a 100644
--- a/pkgs/development/python-modules/pubnub/default.nix
+++ b/pkgs/development/python-modules/pubnub/default.nix
@@ -62,7 +62,9 @@ buildPythonPackage rec {
     description = "Python-based APIs for PubNub";
     homepage = "https://github.com/pubnub/python";
     changelog = "https://github.com/pubnub/python/releases/tag/v${version}";
-    license = with licenses; [ mit ];
+    # PubNub Software Development Kit License Agreement
+    # https://github.com/pubnub/python/blob/master/LICENSE
+    license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [ fab ];
   };
 }
