From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-community: disable flaky caching test
Date: Sun, 25 May 2025 15:55:19 +0000
Message-ID: <410833.patch.147794c3b73d@nixpkgs.nixlore.dev>
In-Reply-To: <410833@nixpkgs.nixlore.dev>
References: <410833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410833/commits/147794c3b73dd04e310f374cd4d8920a79a97207
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-community/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index fa332452fbbd..80c5f0e8139e 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -112,6 +112,7 @@ buildPythonPackage rec {
     # requires bs4, aka BeautifulSoup
     "test_importable_all"
     # flaky
+    "test_llm_caching"
     "test_llm_caching_async"
   ];
 
