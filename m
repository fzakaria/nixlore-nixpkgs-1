From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] das: relax plotly
Date: Thu, 10 Apr 2025 19:31:40 +0000
Message-ID: <397787.patch.d54e9c5c1d6b@nixpkgs.nixlore.dev>
In-Reply-To: <397787@nixpkgs.nixlore.dev>
References: <397787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397787/commits/d54e9c5c1d6bc0d2c3b6a1ecb62f14b3169b3cd9
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/das/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/das/package.nix b/pkgs/by-name/da/das/package.nix
index fdda321b0990..b3a2e25ce6c2 100644
--- a/pkgs/by-name/da/das/package.nix
+++ b/pkgs/by-name/da/das/package.nix
@@ -21,6 +21,7 @@ python3.pkgs.buildPythonApplication rec {
     "defusedxml"
     "netaddr"
     "networkx"
+    "plotly"
   ];
 
   build-system = with python3.pkgs; [ poetry-core ];
