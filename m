From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opence-unwrapped: 410 -> 534
Date: Fri, 11 Dec 2026 22:36:14 +0000
Message-ID: <601062.patch.6fe295bc25d2@nixpkgs.nixlore.dev>
In-Reply-To: <601062@nixpkgs.nixlore.dev>
References: <601062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601062/commits/6fe295bc25d26ba9060b330902f3ea794827c2f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211223614.TF3xK9oPHQ1gldXmQ_vm7ZPPfydiOpi5Y-ILCc9XKNw@z>

---
 pkgs/by-name/op/opence-unwrapped/unwrapped.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opence-unwrapped/unwrapped.nix b/pkgs/by-name/op/opence-unwrapped/unwrapped.nix
index 491536778135..1daa3cba3a8f 100644
--- a/pkgs/by-name/op/opence-unwrapped/unwrapped.nix
+++ b/pkgs/by-name/op/opence-unwrapped/unwrapped.nix
@@ -12,7 +12,7 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "opence-unwrapped";
-  version = "410";
+  version = "534";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -23,7 +23,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     owner = "OpenCommunityEdition";
     repo = "OpenCE";
     tag = "build-${finalAttrs.version}";
-    hash = "sha256-ZFQe5v/TvV459/+3/fnzQiKE8vvfdipKpQOwU7gKGFA=";
+    hash = "sha256-FfbHmAOK17wqO6MqRlH3AwDXdNgaOuGLeuvcocrJfKk=";
   };
 
   patches = [ ./extract-xiso.patch ];
