From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emacs.pkgs.session-management-for-emacs: fix build
Date: Sat, 29 Mar 2025 10:37:16 +0000
Message-ID: <394260.patch.bcdc68e3410d@nixpkgs.nixlore.dev>
In-Reply-To: <394260@nixpkgs.nixlore.dev>
References: <394260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394260/commits/bcdc68e3410d7ae6cdce8e05cf7775fc2bc5e94a
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/session-management-for-emacs/package.nix     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
index 495e274735f4..9896e8bd4b35 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
@@ -8,6 +8,7 @@ melpaBuild rec {
   pname = "session-management-for-emacs";
   ename = "session";
   version = "2.2a";
+  melpaVersion = "2.2"; # default value derived from version is not valid for Emacs
 
   src = fetchzip {
     url = "mirror://sourceforge/emacs-session/session-${version}.tar.gz";
