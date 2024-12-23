From: "gileri" <e+pgp9225@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tt-rss: Disable auto-update on each upstream commit
Date: Mon, 23 Dec 2024 19:58:04 +0000
Message-ID: <367736.patch.d3ac26dcd183@nixpkgs.nixlore.dev>
In-Reply-To: <367736@nixpkgs.nixlore.dev>
References: <367736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367736/commits/d3ac26dcd183fe42cc3e8b2baa935dc52f0923ec
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-rss/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tt/tt-rss/package.nix b/pkgs/by-name/tt/tt-rss/package.nix
index 619e5e97dbca..f6f7fc2cf831 100644
--- a/pkgs/by-name/tt/tt-rss/package.nix
+++ b/pkgs/by-name/tt/tt-rss/package.nix
@@ -1,3 +1,4 @@
+# nixpkgs-update: no auto update
 {
   lib,
   stdenv,
