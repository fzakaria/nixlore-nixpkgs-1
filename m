From: "Colton Donnelly" <colton@donn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.meta.platformMatch: expand documentation
Date: Tue, 27 Feb 2024 19:52:58 +0000
Message-ID: <291910.patch.e1e3ca54eb56@nixpkgs.nixlore.dev>
In-Reply-To: <291910@nixpkgs.nixlore.dev>
References: <291910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291910/commits/e1e3ca54eb564ccb372797c20037655b61cf675a
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/meta.nix b/lib/meta.nix
index 5d5f71d6c3cb..c8e67cbc70e2 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -87,6 +87,10 @@ rec {
 
      We can inject these into a pattern for the whole of a structured platform,
      and then match that.
+
+     Example:
+      lib.meta.platformMatch { system = "aarch64-darwin"; } "aarch64-darwin"
+      => true
   */
   platformMatch = platform: elem: (
     # Check with simple string comparison if elem was a string.
