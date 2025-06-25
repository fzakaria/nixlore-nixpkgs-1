From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-alertmanager-receiver: 2025.5.21 -> 2025.6.25
Date: Wed, 25 Jun 2025 15:47:00 +0000
Message-ID: <419939.patch.f6e6fedc068d@nixpkgs.nixlore.dev>
In-Reply-To: <419939@nixpkgs.nixlore.dev>
References: <419939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419939/commits/f6e6fedc068dce5158aa6b851d42b2ca9ba7f612
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/metio/matrix-alertmanager-receiver/releases/tag/2025.6.25
Full changelog: https://github.com/metio/matrix-alertmanager-receiver/compare/2025.5.21...2025.6.25
---
 pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
index 83f4095e941e..98da7e471610 100644
--- a/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
+++ b/pkgs/by-name/ma/matrix-alertmanager-receiver/package.nix
@@ -7,16 +7,16 @@
 
 buildGo124Module rec {
   pname = "matrix-alertmanager-receiver";
-  version = "2025.5.21";
+  version = "2025.6.25";
 
   src = fetchFromGitHub {
     owner = "metio";
     repo = "matrix-alertmanager-receiver";
     tag = version;
-    hash = "sha256-W0dvaJ1o43un5UskAmpKomZjIHiclOoiOkxGawP0fyk=";
+    hash = "sha256-yB4Yjn1E2qc9Ly64QkBkX1dTZ61YphMN6Y0u2irVxEk=";
   };
 
-  vendorHash = "sha256-ZM7qA73fPPRgs378uDQoYs32e7i8LmBjqZ7RjzWEW28=";
+  vendorHash = "sha256-H8zmh76Sl2F/BnTN6FQz/SGAbQwNuXYnTzbhSOCLrXA=";
 
   ldflags = [
     "-s"
