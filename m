From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] mattermostLatest: track 10.x instead of 10.4.x
Date: Tue, 28 Jan 2025 17:04:44 +0000
Message-ID: <377592.patch.f98662855293@nixpkgs.nixlore.dev>
In-Reply-To: <377592@nixpkgs.nixlore.dev>
References: <377592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377592/commits/f98662855293aff15e589d8db525571dfe1dfa60
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We get a new 10.x release every month, so just track latest.

(cherry picked from commit 5a5938f361337ad9853e25005c2b3aca1ee2ef95)
---
 pkgs/by-name/ma/mattermostLatest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mattermostLatest/package.nix b/pkgs/by-name/ma/mattermostLatest/package.nix
index e39e72d43466..6fe04afdd92e 100644
--- a/pkgs/by-name/ma/mattermostLatest/package.nix
+++ b/pkgs/by-name/ma/mattermostLatest/package.nix
@@ -10,7 +10,7 @@ mattermost.override {
     # See https://docs.mattermost.com/about/mattermost-server-releases.html
     # and make sure the version regex is up to date here.
     # Ensure you also check ../mattermost/package.nix for ESR releases.
-    regex = "^v(10\.4\.[0-9]+)$";
+    regex = "^v(10\.[0-9]+\.[0-9]+)$";
     version = "10.4.1";
     srcHash = "sha256-e7uT30tWhJpEQzlcDUY2huFcupDbe4l8B19Dgub2pg0=";
     vendorHash = "sha256-AcemUxcBoytE/ZoXqaIlxkzAnmGV/C1laDqziMuE+XE=";
