From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oci-cli: remove adamcstephens as maintainer
Date: Tue, 18 Mar 2025 12:26:11 +0000
Message-ID: <390951.patch.d8f9e3972976@nixpkgs.nixlore.dev>
In-Reply-To: <390951@nixpkgs.nixlore.dev>
References: <390951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390951/commits/d8f9e3972976859a0eb2faba5a2ace335ab54d71
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 105bb4170a77..9d0fdeabb14f 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -103,7 +103,6 @@ py.pkgs.buildPythonApplication rec {
       upl
     ];
     maintainers = with maintainers; [
-      adamcstephens
       ilian
       FKouhai
     ];
