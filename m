From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pretix: drop dependency on slimit
Date: Sat, 17 May 2025 10:32:41 +0000
Message-ID: <407882.patch.78029e12b44c@nixpkgs.nixlore.dev>
In-Reply-To: <407882@nixpkgs.nixlore.dev>
References: <407882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407882/commits/78029e12b44c2f281b27416218dd7506838aa27e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was removed some time after 2024.10.
---
 pkgs/by-name/pr/pretix/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 0b755a72229d..9c735d4dd548 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -198,7 +198,6 @@ python.pkgs.buildPythonApplication rec {
       requests
       sentry-sdk
       sepaxml
-      slimit
       stripe
       text-unidecode
       tlds
