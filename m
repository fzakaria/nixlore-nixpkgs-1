From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tts: update relaxed constraints
Date: Fri, 17 Jan 2025 09:07:38 +0000
Message-ID: <374489.patch.9b72e9577dfd@nixpkgs.nixlore.dev>
In-Reply-To: <374489@nixpkgs.nixlore.dev>
References: <374489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374489/commits/9b72e9577dfd98eff058b6aaadb82f95ee73902a
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tts/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tt/tts/package.nix b/pkgs/by-name/tt/tts/package.nix
index 84f4b5122465..3f74f82d7aa8 100644
--- a/pkgs/by-name/tt/tts/package.nix
+++ b/pkgs/by-name/tt/tts/package.nix
@@ -37,6 +37,7 @@ python3.pkgs.buildPythonApplication rec {
         "trainer"
         "spacy\\[ja\\]"
         "transformers"
+        "num2words"
       ];
     in
     ''
