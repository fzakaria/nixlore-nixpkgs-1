From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] decent-sampler: init at 1.9.4
Date: Sat, 09 Dec 2023 03:34:40 +0000
Message-ID: <273058.patch.8e204dd0943e@nixpkgs.nixlore.dev>
In-Reply-To: <273058@nixpkgs.nixlore.dev>
References: <273058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273058/commits/8e204dd0943e47db475b777f4552d6e8e6c3cacb
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/decent-sampler/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ds/decent-sampler/package.nix b/pkgs/by-name/ds/decent-sampler/package.nix
index 5b0087bd173a..476facea0c83 100644
--- a/pkgs/by-name/ds/decent-sampler/package.nix
+++ b/pkgs/by-name/ds/decent-sampler/package.nix
@@ -31,6 +31,7 @@ let
 in
 
 buildFHSEnv {
+    inherit version;
   name = "decent-sampler";
 
   targetPkgs = pkgs: [
