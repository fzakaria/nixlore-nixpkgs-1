From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/tools/admin/awscli2/default.nix
Date: Thu, 23 Nov 2023 02:03:51 +0000
Message-ID: <269351.patch.a16485ca3b5c@nixpkgs.nixlore.dev>
In-Reply-To: <269351@nixpkgs.nixlore.dev>
References: <269351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269351/commits/a16485ca3b5c61fbb47e2699db9130c799236931
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: André Vitor de Lima Matos <andre.vmatos@gmail.com>
(cherry picked from commit 824bd6d71cc8d13efe9f0f1a88c6f12349d9ded7)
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
