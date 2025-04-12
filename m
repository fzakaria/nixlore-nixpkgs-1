From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] keycloak.plugins.quarkus-systemd-notify{,-deployment}: 1.0.1 -> 1.0.2
Date: Sat, 12 Apr 2025 09:45:14 +0000
Message-ID: <398102.patch.33fb59587e3e@nixpkgs.nixlore.dev>
In-Reply-To: <398102@nixpkgs.nixlore.dev>
References: <398102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398102/commits/33fb59587e3e721e1127eddeaa129453847619a7
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/all-plugins.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/all-plugins.nix b/pkgs/by-name/ke/keycloak/all-plugins.nix
index a62b65fe3f4c..aa36bfc0b0c3 100644
--- a/pkgs/by-name/ke/keycloak/all-plugins.nix
+++ b/pkgs/by-name/ke/keycloak/all-plugins.nix
@@ -13,15 +13,15 @@
     (fetchMavenArtifact {
       groupId = "io.quarkiverse.systemd.notify";
       artifactId = "quarkus-systemd-notify";
-      version = "1.0.1";
-      hash = "sha256-3I4j22jyIpokU4kdobkt6cDsALtxYFclA+DV+BqtmLY=";
+      version = "1.0.2";
+      hash = "sha256-tADHHxpGRzj6cZ0K83M5eQXkRs+Px4n8daNeQu00UHI=";
     }).passthru.jar;
 
   quarkus-systemd-notify-deployment =
     (fetchMavenArtifact {
       groupId = "io.quarkiverse.systemd.notify";
       artifactId = "quarkus-systemd-notify-deployment";
-      version = "1.0.1";
-      hash = "sha256-xHxzBxriSd/OU8gEcDG00VRkJYPYJDfAfPh/FkQe+zg=";
+      version = "1.0.2";
+      hash = "sha256-NB+JAt0T3lL6YYudZbSTxv107SRWzzECndjyAKbmJBE=";
     }).passthru.jar;
 }
