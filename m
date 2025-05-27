From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libphonenumber: add wegank as maintainer
Date: Tue, 27 May 2025 01:19:28 +0000
Message-ID: <411272.patch.a785bf33ca43@nixpkgs.nixlore.dev>
In-Reply-To: <411272@nixpkgs.nixlore.dev>
References: <411272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411272/commits/a785bf33ca43c2628c86589dd07fc540f3661c56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libphonenumber/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index 4dbc906e999b..f21c0bf91782 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -58,6 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Google's i18n library for parsing and using phone numbers";
     homepage = "https://github.com/google/libphonenumber";
     license = licenses.asl20;
-    maintainers = with maintainers; [ illegalprime ];
+    maintainers = with maintainers; [
+      illegalprime
+      wegank
+    ];
   };
 })
