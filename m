From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetty_12: 12.0.11 -> 12.0.12
Date: Sun, 25 Aug 2024 10:27:04 +0000
Message-ID: <337221.patch.b409a1c3bd33@nixpkgs.nixlore.dev>
In-Reply-To: <337221@nixpkgs.nixlore.dev>
References: <337221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337221/commits/b409a1c3bd334bb8940e024a611abe1f823ae9c7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jetty/jetty.project/releases/tag/jetty-12.0.12
---
 pkgs/servers/http/jetty/12.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/jetty/12.x.nix b/pkgs/servers/http/jetty/12.x.nix
index 0bbcb76e03a3..a7039fa48932 100644
--- a/pkgs/servers/http/jetty/12.x.nix
+++ b/pkgs/servers/http/jetty/12.x.nix
@@ -1,4 +1,4 @@
 import ./common.nix {
-  version = "12.0.11";
-  hash = "sha256-5fZMHb2ZpkoAFY/v124F+99Kq9vZypSYrG8QmQ/RK6k=";
+  version = "12.0.12";
+  hash = "sha256-CFdVT+AYK2KvXRzqMtTLz89BsXSuPolv+2u8EbTsil4=";
 }
