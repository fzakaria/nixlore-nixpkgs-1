From: "Michael Bianco" <iloveitaly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: missing font package
Date: Thu, 13 Jun 2024 08:00:01 +0000
Message-ID: <319508.patch.131c8d944129@nixpkgs.nixlore.dev>
In-Reply-To: <319508@nixpkgs.nixlore.dev>
References: <319508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319508/commits/131c8d9441290784517ef763acf0931b8659cd73
X-GitHub-Login: iloveitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this, I received various errors and crashes when attempting to use chrome in headless mode
---
 pkgs/applications/networking/browsers/chromium/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 691a20f92c8d..d0bfd8c5f1d7 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -43,6 +43,7 @@
 , libffi
 , libepoxy
 , libevdev
+, libpangocairo
 # postPatch:
 , glibc # gconv + locale
 # postFixup:
