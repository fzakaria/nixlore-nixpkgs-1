From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslogng: add setuptools to python deps to fix build
Date: Sat, 06 Apr 2024 12:34:33 +0000
Message-ID: <302090.patch.f00946273c09@nixpkgs.nixlore.dev>
In-Reply-To: <302090@nixpkgs.nixlore.dev>
References: <302090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302090/commits/f00946273c0936950952a54ff4cb79b9fb3047f9
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syslogng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
index 7e95f78b1888..637d1099afbd 100644
--- a/pkgs/by-name/sy/syslogng/package.nix
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -51,6 +51,7 @@ let
     requests
     requests-oauthlib
     rsa
+    setuptools
     six
     urllib3
     websocket-client
