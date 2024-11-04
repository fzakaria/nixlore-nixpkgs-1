From: "Kek5chen" <kx@imkx.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onionshare: fix runtime
Date: Mon, 04 Nov 2024 21:24:06 +0000
Message-ID: <353714.patch.0acd19c9fc14@nixpkgs.nixlore.dev>
In-Reply-To: <353714@nixpkgs.nixlore.dev>
References: <353714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353714/commits/0acd19c9fc147d487154242239bd851c67c4b142
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/onionshare/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index 9e7152393a4d..e0b6a80c1749 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -82,6 +82,7 @@ rec {
       pysocks
       qrcode
       requests
+      setuptools
       stem
       unidecode
       waitress
