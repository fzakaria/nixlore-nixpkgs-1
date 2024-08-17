From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] emacsPackages.voicemacs: add missing dependency el-patch
Date: Sat, 17 Aug 2024 19:05:51 +0000
Message-ID: <335440.patch.43303ab4bde0@nixpkgs.nixlore.dev>
In-Reply-To: <335440@nixpkgs.nixlore.dev>
References: <335440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335440/commits/43303ab4bde05c1e5ba15f87e3f36851b63e3f2e
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/voicemacs/package.nix  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/package.nix
index dbbec44f9ccc..5107bd77f63a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/voicemacs/package.nix
@@ -15,6 +15,7 @@
   porthole,
   unstableGitUpdater,
   yasnippet,
+  el-patch,
 }:
 
 melpaBuild {
@@ -45,6 +46,7 @@ melpaBuild {
     nav-flash
     porthole
     yasnippet
+    el-patch
   ];
 
   passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
