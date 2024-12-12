From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana-agent: 0.43.3 -> 0.43.4
Date: Thu, 12 Dec 2024 16:28:29 +0000
Message-ID: <364650.patch.275eb6426336@nixpkgs.nixlore.dev>
In-Reply-To: <364650@nixpkgs.nixlore.dev>
References: <364650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364650/commits/275eb6426336c3ec70759cb66ed8049601c8e7a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 048918ed92d1dd21313d7016ebd8bd0254a73f97)
---
 pkgs/by-name/gr/grafana-agent/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana-agent/package.nix b/pkgs/by-name/gr/grafana-agent/package.nix
index 951258d63f10..c88b2481b7fd 100644
--- a/pkgs/by-name/gr/grafana-agent/package.nix
+++ b/pkgs/by-name/gr/grafana-agent/package.nix
@@ -17,21 +17,21 @@
 # FIXME: unpin when fixed upstream
 buildGo122Module rec {
   pname = "grafana-agent";
-  version = "0.43.3";
+  version = "0.43.4";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "agent";
     rev = "v${version}";
-    hash = "sha256-10H3qcvjbmwKL06u+gCxfAdn1z6HaJ/8sWoVa2/ojnA=";
+    hash = "sha256-VmGxe2bwp7It1Po+6kLia952PcT2MIg60qp3V/uRvUM=";
   };
 
-  vendorHash = "sha256-NtFdrdDnuLT5CSax81smNnZxe+I9OouwVyIANyTNzF8=";
+  vendorHash = "sha256-aFGxRw0l56tO3NxpzAKKj8fl4Uj4tSVWqCK3YcZjjMc=";
   proxyVendor = true; # darwin/linux hash mismatch
 
   frontendYarnOfflineCache = fetchYarnDeps {
     yarnLock = src + "/internal/web/ui/yarn.lock";
-    hash = "sha256-bnJL7W7VfJIrJKvRt9Q6kdEyjLH/IJoCi0TENxz7SUE=";
+    hash = "sha256-kThqcjQ7qdSSs6bItSfLSW1WXpEYEA9BSLmyRfeCLyw=";
   };
 
   ldflags = let
