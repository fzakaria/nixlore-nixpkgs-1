From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/by-name/am/amp-cli/package.nix
Date: Fri, 04 Jul 2025 08:36:53 +0000
Message-ID: <422339.patch.11fe49d0b1f2@nixpkgs.nixlore.dev>
In-Reply-To: <422339@nixpkgs.nixlore.dev>
References: <422339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422339/commits/11fe49d0b1f2981b6e4cb22b837198031562e0bc
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index f2ecad7905bc..f441898b5824 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -6,7 +6,7 @@
 }:
 
 writeShellApplication {
-  name = "amp-cli";
+  name = "amp";
   
   runtimeInputs = [
     nodejs_22
