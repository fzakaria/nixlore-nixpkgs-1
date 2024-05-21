From: "Dhananjay Balan" <mail@dbalan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] awscli: 1.32.58 -> 1.32.109
Date: Tue, 21 May 2024 21:07:35 +0000
Message-ID: <313488.patch.03691df07e22@nixpkgs.nixlore.dev>
In-Reply-To: <313488@nixpkgs.nixlore.dev>
References: <313488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313488/commits/03691df07e22658384970783cb4524b4e425bb56
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/awscli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index 1c6cce5c8bc8..568282fa86ab 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -20,7 +20,7 @@ let
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-GPcXkl2H0XNaeqt2/qD5+KvW23dRB0X+zLWo9hLigQM=";
+      hash = "sha256-96hFvXs3Fcvad+PBEpS9RFMJkcD1qHqfQ+8gtVfEbnc=";
     };
 
     nativeBuildInputs = [
