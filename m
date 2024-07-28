From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] terraspace: remove version from Gemfile
Date: Sun, 28 Jul 2024 21:04:22 +0000
Message-ID: <330732.patch.99e24c606aba@nixpkgs.nixlore.dev>
In-Reply-To: <330732@nixpkgs.nixlore.dev>
References: <330732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330732/commits/99e24c606aba1531c68b65ffbf081d963c0d2f05
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8dc9835b188149b8c056c44d7688d799eab4cfe3)
---
 pkgs/applications/networking/cluster/terraspace/Gemfile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraspace/Gemfile b/pkgs/applications/networking/cluster/terraspace/Gemfile
index 7a6bbf7cc943..3e9579dd75cf 100644
--- a/pkgs/applications/networking/cluster/terraspace/Gemfile
+++ b/pkgs/applications/networking/cluster/terraspace/Gemfile
@@ -1,2 +1,2 @@
 source "https://rubygems.org"
-gem "terraspace", '~> 2.2.8'
+gem "terraspace"
