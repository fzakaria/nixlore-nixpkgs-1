From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] .editorconfig: Have final newline in nix/**/.version
Date: Mon, 25 Nov 2024 15:57:31 +0000
Message-ID: <359030.patch.680bd0743656@nixpkgs.nixlore.dev>
In-Reply-To: <359030@nixpkgs.nixlore.dev>
References: <359030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359030/commits/680bd0743656f8a6aee29586ac0b368d59b0a590
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.editorconfig b/.editorconfig
index 1d2259154e48..52f3110d8be6 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -104,6 +104,9 @@ insert_final_newline = unset
 [pkgs/servers/dict/wordnet_structures.py]
 trim_trailing_whitespace = unset
 
+[pkgs/tools/package-management/nix/**/.version]
+insert_final_newline = true
+
 [pkgs/tools/misc/timidity/timidity.cfg]
 trim_trailing_whitespace = unset
 
