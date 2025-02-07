From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos-rebuild-ng: check for debugger statements
Date: Fri, 07 Feb 2025 02:03:20 +0000
Message-ID: <379975.patch.cca8865fa635@nixpkgs.nixlore.dev>
In-Reply-To: <379975@nixpkgs.nixlore.dev>
References: <379975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379975/commits/cca8865fa63550ab91ff0de2c54b361ba41880f1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
---
 pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
index 459f7d63efc7..ce82542ad0ce 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/pyproject.toml
@@ -43,6 +43,8 @@ extend-select = [
     "A",
     # Better list/set/dict comprehensions
     "C4",
+    # Check for debugger statements
+    "T10",
     # ensure imports are sorted
     "I",
     # Automatically upgrade syntax for newer versions
