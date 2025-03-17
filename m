From: "Peter Kling" <1018801+pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pyzstd: add pitkling as maintainer
Date: Mon, 17 Mar 2025 22:50:03 +0000
Message-ID: <390799.patch.474d8bd3cf71@nixpkgs.nixlore.dev>
In-Reply-To: <390799@nixpkgs.nixlore.dev>
References: <390799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390799/commits/474d8bd3cf71f4cedf7e69e15c320f68c628ee25
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b83d795fb5ac7cba717764a12aa6f9ac67956978)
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
