From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ledger-bitcoin: 0.3.0 -> 0.4.0
Date: Sun, 09 Mar 2025 07:56:19 +0000
Message-ID: <388388.patch.39c47cebd3fd@nixpkgs.nixlore.dev>
In-Reply-To: <388388@nixpkgs.nixlore.dev>
References: <388388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388388/commits/39c47cebd3fdea747917854b755ed220f2b68790
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ledger-bitcoin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ledger-bitcoin/default.nix b/pkgs/development/python-modules/ledger-bitcoin/default.nix
index fc22db58923b..0c4b5a1704c6 100644
--- a/pkgs/development/python-modules/ledger-bitcoin/default.nix
+++ b/pkgs/development/python-modules/ledger-bitcoin/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "ledger-bitcoin";
-  version = "0.3.0";
+  version = "0.4.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit version;
     pname = "ledger_bitcoin";
-    hash = "sha256-rZzerzOkVWK71brmdRAluGmi+B1usCZ90GKgH1klpNU=";
+    hash = "sha256-IkJFLnjPS1fIuNNQnoMYYP1IUbChv6uV8vXj9H1NFQA=";
   };
 
   nativeBuildInputs = [ setuptools ];
