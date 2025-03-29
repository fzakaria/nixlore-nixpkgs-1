From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emacs.pkgs.pod-mode: fix build
Date: Sat, 29 Mar 2025 10:37:17 +0000
Message-ID: <394260.patch.4a760ed59d23@nixpkgs.nixlore.dev>
In-Reply-To: <394260@nixpkgs.nixlore.dev>
References: <394260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394260/commits/4a760ed59d235769c666a56f072e9a27d41f4c43
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/pod-mode/package.nix    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix
index bf6d2aef72ce..88bf60e1cc16 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/pod-mode/package.nix
@@ -15,6 +15,7 @@ let
 in
 melpaBuild {
   inherit pname version src;
+  melpaVersion = "1.4"; # upstream versions such as 1.04 are not supported
 
   outputs = [
     "out"
