From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badvpn: add comment about observed stability
Date: Fri, 11 Dec 2026 22:15:27 +0000
Message-ID: <601055.patch.9b2e96ddd0a7@nixpkgs.nixlore.dev>
In-Reply-To: <601055@nixpkgs.nixlore.dev>
References: <601055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601055/commits/9b2e96ddd0a79d3e5bb069fcfa767240ab884f2b
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badvpn/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/badvpn/package.nix b/pkgs/by-name/ba/badvpn/package.nix
index cee4346e0ce1..9ca8c961fe69 100644
--- a/pkgs/by-name/ba/badvpn/package.nix
+++ b/pkgs/by-name/ba/badvpn/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Set of network-related (mostly VPN-related) tools";
+    # Archived but just keeps being useful without any changes
+    # Lack of upstream maintenance to be considered when there is a problem
     homepage = "https://github.com/ambrop72/badvpn";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ raskin ];
