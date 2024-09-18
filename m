From: "techknowlogick" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: import missing googleapis-common-protos dep
Date: Wed, 18 Sep 2024 19:22:45 +0000
Message-ID: <342865.patch.408795e2c1fd@nixpkgs.nixlore.dev>
In-Reply-To: <342865@nixpkgs.nixlore.dev>
References: <342865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342865/commits/408795e2c1fd811e2b250373a2790f3bfdc62bad
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 4669146115d5..c57cd2b11520 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -86,6 +86,7 @@ python3.pkgs.buildPythonApplication rec {
     flask-cors
     fpdf2
     google-generativeai
+    googleapis-common-protos
     langchain
     langchain-chroma
     langchain-community
