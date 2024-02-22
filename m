From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] floorp: use `branding` parameter of `buildMozillaMach`
Date: Thu, 22 Feb 2024 20:30:09 +0000
Message-ID: <290699.patch.882f4ce4b289@nixpkgs.nixlore.dev>
In-Reply-To: <290699@nixpkgs.nixlore.dev>
References: <290699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290699/commits/882f4ce4b289fb8d01b3cdd0ea08e8865f040a16
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
(cherry picked from commit ff516bb178e3c3ba73f1043003979466540e757e)
---
 pkgs/applications/networking/browsers/floorp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 099e9fcde4b6..a987356732ef 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -10,6 +10,7 @@
   packageVersion = "11.9.0";
   applicationName = "Floorp";
   binaryName = "floorp";
+  branding = "browser/branding/official";
 
   # Must match the contents of `browser/config/version.txt` in the source tree
   version = "115.7.0";
@@ -25,7 +26,6 @@
   extraConfigureFlags = [
     "--with-app-name=${pname}"
     "--with-app-basename=${applicationName}"
-    "--with-branding=browser/branding/official"
     "--with-distribution-id=app.floorp.Floorp"
     "--with-unsigned-addon-scopes=app,system"
     "--allow-addon-sideload"
