From: =?utf-8?q?AsPulse_/_=E3=81=82=E3=81=99=E3=81=B1=E3=82=8B?= <contact@aspulse.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add aspulse
Date: Fri, 23 Feb 2024 04:45:32 +0000
Message-ID: <290766.patch.637caf331a6a@nixpkgs.nixlore.dev>
In-Reply-To: <290766@nixpkgs.nixlore.dev>
References: <290766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290766/commits/637caf331a6a27b894f803d0626e250805b6e879
X-GitHub-Login: AsPulse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 21c1cbd98b88..9f2aead5f21b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1755,6 +1755,15 @@
     githubId = 453170;
     name = "Alastair Pharo";
   };
+  aspulse = {
+    email = "contact@aspulse.dev";
+    github = "aspulse";
+    githubId = 84216737;
+    name = "AsPulse / あすぱる";
+    keys = [{
+      fingerprint = "C919 E69E A7C0 E147 9E0F  C26E 1EDA D0C6 70BD 062D";
+    }];
+  };
   astavie = {
     email = "astavie@pm.me";
     github = "astavie";
