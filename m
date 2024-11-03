From: "NPN" <102634596+PNP-MA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Update pkgs/by-name/su/sublist3r/package.nix
Date: Sun, 03 Nov 2024 13:42:32 +0000
Message-ID: <353380.patch.998c1ca86381@nixpkgs.nixlore.dev>
In-Reply-To: <353380@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380/commits/998c1ca86381c0209e347ae318d5057bd16f2f3b
X-GitHub-Login: PNP-MA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/by-name/su/sublist3r/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/sublist3r/package.nix b/pkgs/by-name/su/sublist3r/package.nix
index a4c067a359f5..ce7b7ab516a1 100644
--- a/pkgs/by-name/su/sublist3r/package.nix
+++ b/pkgs/by-name/su/sublist3r/package.nix
@@ -33,6 +33,7 @@ python3Packages.buildPythonApplication rec {
       data sources and provides a quick overview of the target's surface area.
     '';
     homepage = "https://github.com/aboul3la/Sublist3r";
+    changelog = "https://github.com/aboul3la/Sublist3r/releases/tag/${version}";
     license = licenses.gpl2Only;
     maintainers = with maintainers;
       [ PNP-MA ]; # Replace with your Nixpkgs username
