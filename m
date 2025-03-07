From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.langsmith: remove unused input
Date: Fri, 07 Mar 2025 11:03:46 +0000
Message-ID: <387872.patch.365dd78d33c6@nixpkgs.nixlore.dev>
In-Reply-To: <387872@nixpkgs.nixlore.dev>
References: <387872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387872/commits/365dd78d33c62595655fc34296a7f60cb1bd14c6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langsmith/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index f94443a259c5..b6671d00ab68 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -9,7 +9,6 @@
 
   # dependencies
   httpx,
-  langchain-core,
   orjson,
   pydantic,
   requests,
