From: "Underknowledge" <Wagner.beccard+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] Build flags update package.nix
Date: Wed, 21 Aug 2024 12:50:20 +0000
Message-ID: <336321.patch.7ea4007265ff@nixpkgs.nixlore.dev>
In-Reply-To: <336321@nixpkgs.nixlore.dev>
References: <336321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336321/commits/7ea4007265ffb8e6c618c5e5d2105656b7f38872
X-GitHub-Login: Underknowledge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-redfish-exporter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix b/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix
index 6f35e926165b..6864852042f3 100644
--- a/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-redfish-exporter/package.nix
@@ -18,6 +18,8 @@ buildGoModule rec {
     "-X 'main.Version=${version}'"
     "-X 'main.BuildRevision=${src.rev}'"
     "-X 'main.BuildBranch=master'"
+    "-X 'main.BuildUser=nix@nixpkgs'"
+    "-X 'main.BuildDate=unknown'"
   ];
 
   # Todo?
