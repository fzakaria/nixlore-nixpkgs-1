From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/by-name/am/amp-cli/package.nix
Date: Fri, 04 Jul 2025 08:36:52 +0000
Message-ID: <422339.patch.d63696358072@nixpkgs.nixlore.dev>
In-Reply-To: <422339@nixpkgs.nixlore.dev>
References: <422339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422339/commits/d636963580728cf8dc0fc93712b508a836f2a778
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index ac07bdeaa93f..f2ecad7905bc 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -19,7 +19,7 @@ writeShellApplication {
 
   passthru.tests.version = testers.testVersion {
     package = (writeShellApplication {
-      name = "amp-cli";
+      name = "amp";
       runtimeInputs = [ nodejs_22 ];
       text = ''exec npx --yes @sourcegraph/amp "$@"'';
     });
