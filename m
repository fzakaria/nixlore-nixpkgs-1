From: "MulliganSecurity" <mulligansecurity@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/by-name/on/onionbalance/package.nix
Date: Tue, 04 Feb 2025 23:28:38 +0000
Message-ID: <379439.patch.0dc458060735@nixpkgs.nixlore.dev>
In-Reply-To: <379439@nixpkgs.nixlore.dev>
References: <379439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379439/commits/0dc458060735413e2457f6214467628bb5284b56
X-GitHub-Login: MulliganSecurity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Arne Keller <arne.keller@posteo.de>
---
 pkgs/by-name/on/onionbalance/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onionbalance/package.nix b/pkgs/by-name/on/onionbalance/package.nix
index 5f52d511416d..939e2ab45931 100644
--- a/pkgs/by-name/on/onionbalance/package.nix
+++ b/pkgs/by-name/on/onionbalance/package.nix
@@ -70,7 +70,7 @@ let
     ];
 
     meta = {
-      description = "onionbalance config generator";
+      description = "Onionbalance config generator";
       homepage = "https://gitlab.torproject.org/tpo/onion-services/onionbalance";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ MulliganSecurity ];
