From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-alloy: 1.3.0 -> 1.3.1
Date: Tue, 27 Aug 2024 19:25:41 +0000
Message-ID: <337774.patch.4c24f31c8ed8@nixpkgs.nixlore.dev>
In-Reply-To: <337774@nixpkgs.nixlore.dev>
References: <337774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337774/commits/4c24f31c8ed8a43adc1dfa14a07ca514eed538e4
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/alloy/releases/tag/v1.3.1

https://github.com/grafana/alloy/blob/v1.3.1/CHANGELOG.md

diff: https://github.com/grafana/alloy/compare/v1.3.0...v1.3.1
---
 pkgs/by-name/gr/grafana-alloy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index 0f44842fd596..e9eb1133f1f1 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -16,13 +16,13 @@
 
 buildGoModule rec {
   pname = "grafana-alloy";
-  version = "1.3.0";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "grafana";
     repo = "alloy";
-    hash = "sha256-2OpBRSX/t6hwf1fHogrNTuDAmKArVXxwKHXuHyTXnYA=";
+    hash = "sha256-6YjQUIHZmuguzqTeaLgkrM/WdBPZu/KUXUDOmEB7rNQ=";
   };
 
   proxyVendor = true;
