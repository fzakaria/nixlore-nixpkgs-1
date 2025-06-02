From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] alpaca: add kokoro
Date: Mon, 02 Jun 2025 02:25:29 +0000
Message-ID: <413100.patch.0562ee041085@nixpkgs.nixlore.dev>
In-Reply-To: <413100@nixpkgs.nixlore.dev>
References: <413100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413100/commits/0562ee041085faa8ed5af03f0600754a374ab6e1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 78b1263c3610..e7a06c361697 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -59,6 +59,11 @@ python3Packages.buildPythonApplication rec {
     matplotlib
     openai
     markitdown
+    kokoro
+    loguru
+    torch
+    transformers
+    misaki
   ];
 
   optional-dependencies = {
