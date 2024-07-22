From: "Corinna Raab" <cor.rizzle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.google-cloud-pubsub: 2.21.1 -> 2.22.0
Date: Mon, 22 Jul 2024 13:18:22 +0000
Message-ID: <329156.patch.f3a4288c2585@nixpkgs.nixlore.dev>
In-Reply-To: <329156@nixpkgs.nixlore.dev>
References: <329156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329156/commits/f3a4288c2585d360ea54f037e2302950f4cdf728
X-GitHub-Login: cor-rizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/python-pubsub/blob/v2.22.0/CHANGELOG.md
---
 .../python-modules/google-cloud-pubsub/default.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-pubsub/default.nix b/pkgs/development/python-modules/google-cloud-pubsub/default.nix
index 4f4877e3589a..243cfc2e445d 100644
--- a/pkgs/development/python-modules/google-cloud-pubsub/default.nix
+++ b/pkgs/development/python-modules/google-cloud-pubsub/default.nix
@@ -24,8 +24,9 @@ buildPythonPackage rec {
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-T6lufyADWczEnPZlfjGsNfXm5V0A+7PO36ZykDz3WyQ=";
+    pname = "google_cloud_pubsub";
+    inherit version;
+    hash = "sha256-pMKxpcosCzLI03dshfSYJmw9eWlmlupnAQyFe0WvF9g=";
   };
 
   build-system = [ setuptools ];
