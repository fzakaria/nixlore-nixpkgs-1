From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] eztrace: add meta.downloadPage
Date: Tue, 11 Mar 2025 00:12:17 +0000
Message-ID: <388855.patch.bf1a4caeccac@nixpkgs.nixlore.dev>
In-Reply-To: <388855@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855/commits/bf1a4caeccacb744f49508119b63db5b255a2f59
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/eztrace/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
index 3f5ddb0a8125..9b95c11d6737 100644
--- a/pkgs/by-name/ez/eztrace/package.nix
+++ b/pkgs/by-name/ez/eztrace/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Tool that aims at generating automatically execution trace from HPC programs";
     homepage = "https://eztrace.gitlab.io/eztrace/index.html";
+    downloadPage = "https://gitlab.com/eztrace/eztrace/";
     license = lib.licenses.cecill-b;
     maintainers = [ lib.maintainers.xokdvium ];
     mainProgram = "eztrace";
