From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] docstring
Date: Wed, 27 Nov 2024 20:55:39 +0000
Message-ID: <359668.patch.645c1f6ea7ce@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/645c1f6ea7ce9c09806680fb5471032947b95d58
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index b229c92c6dc2..a0b86dd34d05 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -482,9 +482,9 @@ rec {
   # This function associates arbitrary strings with attribute paths in the form
   # of a list of name-value pairs consumable by `builtins.listToAttrs`.
   #
-  # To declare the attribute path, you simply declare an attrset containing the
-  # path and set its final attribute equal to the string which you want to
-  # associate the path with.
+  # To declare the attribute paths, you simply declare an attrset with
+  # (optionally) nested attributes that describe the paths and set the final
+  # attributes equal to the strings which you want to associate the paths with.
   #
   # This also works with paths that require quoting; simply quote your
   # specification's attributes as usual.
@@ -529,9 +529,9 @@ rec {
   # This function associates arbitrary strings with attribute paths in the form
   # of an attrset.
   #
-  # To declare the attribute path, you simply declare an attrset containing the
-  # path and set its final attribute equal to the string which you want to
-  # associate the path with.
+  # To declare the attribute paths, you simply declare an attrset with
+  # (optionally) nested attributes that describe the paths and set the final
+  # attributes equal to the strings which you want to associate the paths with.
   #
   # This also works with paths that require quoting; simply quote your
   # specification's attributes as usual.
