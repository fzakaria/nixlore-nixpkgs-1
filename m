From: "NPN" <102634596+PNP-MA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update pkgs/by-name/su/sublist3r/package.nix
Date: Sun, 03 Nov 2024 13:42:30 +0000
Message-ID: <353380.patch.bc99c0b1931c@nixpkgs.nixlore.dev>
In-Reply-To: <353380@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380/commits/bc99c0b1931c71849fdf2f07bde4e3b06966f0ef
X-GitHub-Login: PNP-MA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/by-name/su/sublist3r/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sublist3r/package.nix b/pkgs/by-name/su/sublist3r/package.nix
index 2b664da3ba89..7a486fbd496d 100644
--- a/pkgs/by-name/su/sublist3r/package.nix
+++ b/pkgs/by-name/su/sublist3r/package.nix
@@ -33,7 +33,7 @@ python3Packages.buildPythonApplication rec {
       data sources and provides a quick overview of the target's surface area.
     '';
     homepage = "https://github.com/aboul3la/Sublist3r";
-    license = licenses.gpl3Plus;
+    license = licenses.gpl2Only;
     maintainers = with maintainers;
       [ PNP-MA ]; # Replace with your Nixpkgs username
     platforms = platforms.all;
