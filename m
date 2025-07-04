From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Update pkgs/by-name/am/amp-cli/package.nix
Date: Fri, 04 Jul 2025 08:36:51 +0000
Message-ID: <422339.patch.964f6bf3ea1c@nixpkgs.nixlore.dev>
In-Reply-To: <422339@nixpkgs.nixlore.dev>
References: <422339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422339/commits/964f6bf3ea1ca89d90331fd71007ef2add23e976
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index ab67dd65dd3e..ac07bdeaa93f 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -23,7 +23,7 @@ writeShellApplication {
       runtimeInputs = [ nodejs_22 ];
       text = ''exec npx --yes @sourcegraph/amp "$@"'';
     });
-    command = "HOME=$(mktemp -d) amp-cli --version";
+    command = "HOME=$(mktemp -d) amp --version";
   };
   
   meta = {
