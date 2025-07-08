From: "Laurent Flaster" <laurentf84@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/by-name/ge/gemini-cli-nightly/package.nix
Date: Tue, 08 Jul 2025 14:41:08 +0000
Message-ID: <423498.patch.71e0d34dc395@nixpkgs.nixlore.dev>
In-Reply-To: <423498@nixpkgs.nixlore.dev>
References: <423498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423498/commits/71e0d34dc39574d58e82a1225b3d51aaec239ec2
X-GitHub-Login: batou069
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/ge/gemini-cli-nightly/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/gemini-cli-nightly/package.nix b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
index 5cd0ea4b9fa1..1434d8973037 100644
--- a/pkgs/by-name/ge/gemini-cli-nightly/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-nightly/package.nix
@@ -56,6 +56,7 @@ buildNpmPackage (finalAttrs: {
     cp -r packages/core $out/share/gemini-cli/node_modules/@google/gemini-cli-core
 
     ln -s $out/share/gemini-cli/node_modules/@google/gemini-cli/dist/index.js $out/bin/gemini
+    chmod +x $out/bin/gemini
     runHook postInstall
   '';
 
