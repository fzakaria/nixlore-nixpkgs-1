From: "MulliganSecurity" <mulligansecurity@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/by-name/on/onionbalance/package.nix
Date: Tue, 04 Feb 2025 23:28:37 +0000
Message-ID: <379439.patch.4a103b8ca69d@nixpkgs.nixlore.dev>
In-Reply-To: <379439@nixpkgs.nixlore.dev>
References: <379439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379439/commits/4a103b8ca69dd6bb4fe39820f13978c2ed7beefc
X-GitHub-Login: MulliganSecurity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/on/onionbalance/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
index 88e3803ad526..5f52d511416d 100644
--- a/pkgs/by-name/on/onionbalance/package.nix
+++ b/pkgs/by-name/on/onionbalance/package.nix
@@ -74,7 +74,7 @@ let
       homepage = "https://gitlab.torproject.org/tpo/onion-services/onionbalance";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ MulliganSecurity ];
-      platforms = platforms.linux;
+      platforms = lib.platforms.linux;
       mainProgram = "onionbalance-config";
     };
 
