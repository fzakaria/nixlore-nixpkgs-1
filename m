From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/tools/admin/awscli2/default.nix
Date: Sun, 19 Nov 2023 22:32:52 +0000
Message-ID: <268590.patch.824bd6d71cc8@nixpkgs.nixlore.dev>
In-Reply-To: <268590@nixpkgs.nixlore.dev>
References: <268590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268590/commits/824bd6d71cc8d13efe9f0f1a88c6f12349d9ded7
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: André Vitor de Lima Matos <andre.vmatos@gmail.com>
---
 pkgs/tools/admin/awscli2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
index be0947143198..f8a8f108c562 100644
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -19,7 +19,7 @@ let
           hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
         };
       });
-      urllib3 = prev.urllib3.overridePythonAttrs (prev: {
+      urllib3 = prev.urllib3.overridePythonAttrs (prev: rec {
         pyproject = true;
         nativeBuildInputs = with python3.pkgs; [
           setuptools
