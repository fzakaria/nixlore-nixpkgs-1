From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pyzstd: add pitkling as maintainer
Date: Sat, 22 Feb 2025 20:18:55 +0000
Message-ID: <384329.patch.b83d795fb5ac@nixpkgs.nixlore.dev>
In-Reply-To: <384329@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329/commits/b83d795fb5ac7cba717764a12aa6f9ac67956978
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzstd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyzstd/default.nix b/pkgs/development/python-modules/pyzstd/default.nix
index 62e77d821d08..df57669e8dcf 100644
--- a/pkgs/development/python-modules/pyzstd/default.nix
+++ b/pkgs/development/python-modules/pyzstd/default.nix
@@ -56,6 +56,7 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       MattSturgeon
+      pitkling
       PopeRigby
     ];
   };
