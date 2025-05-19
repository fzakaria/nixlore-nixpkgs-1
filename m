From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maigret: mark as broken on darwin
Date: Mon, 19 May 2025 17:21:30 +0000
Message-ID: <408798.patch.f218242aa97e@nixpkgs.nixlore.dev>
In-Reply-To: <408798@nixpkgs.nixlore.dev>
References: <408798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408798/commits/f218242aa97ec50563b6c8d39aba72edd5881032
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maigret/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index 02783588293e..cdea13a209a5 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -108,5 +108,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://maigret.readthedocs.io";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
