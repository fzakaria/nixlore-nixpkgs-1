From: "nichtsundniemand" <rufus.schaefing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cue: Switch to using `tag` inside of `fetchFromGitHub`
Date: Fri, 31 Jan 2025 22:35:39 +0000
Message-ID: <378363.patch.bae3d399e4ea@nixpkgs.nixlore.dev>
In-Reply-To: <378363@nixpkgs.nixlore.dev>
References: <378363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378363/commits/bae3d399e4eac8ef6ab9816d79f37355f62f73eb
X-GitHub-Login: nichtsundniemand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cue/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cue/package.nix b/pkgs/by-name/cu/cue/package.nix
index 68d542b3b514..1e3746a69a2a 100644
--- a/pkgs/by-name/cu/cue/package.nix
+++ b/pkgs/by-name/cu/cue/package.nix
@@ -16,7 +16,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "cue-lang";
     repo = "cue";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-/2oVu1zij+8/qdDl4gApsNqdKwb1O7q5Xcdc3/djGn8=";
   };
 
