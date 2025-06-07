From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonar-scanner-cli: 7.1.0.4889 -> 5.0.2.4997
Date: Sat, 07 Jun 2025 09:03:27 +0000
Message-ID: <414688.patch.bd881f74c430@nixpkgs.nixlore.dev>
In-Reply-To: <414688@nixpkgs.nixlore.dev>
References: <414688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414688/commits/bd881f74c430ac409127e1a5f178d51a846bf4a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonar-scanner-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
index 84e1f3c14875..ca45877ba92e 100644
--- a/pkgs/by-name/so/sonar-scanner-cli/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli/package.nix
@@ -11,16 +11,16 @@
 
 maven.buildMavenPackage rec {
   pname = "sonar-scanner-cli";
-  version = "7.1.0.4889";
+  version = "5.0.2.4997";
 
   src = fetchFromGitHub {
     owner = "SonarSource";
     repo = "sonar-scanner-cli";
     tag = version;
-    hash = "sha256-6TUwk9TyXzGHIEKkzELH+EQppCPLCg192a4ed1ycFrk=";
+    hash = "sha256-GgWIms0L4Gszm26OZpdw4zTQ6ojd6drF/6jCGL0mT1U=";
   };
 
-  mvnHash = "sha256-uPdnXT/QuhGJ+9Y7TouR+nNm3SUyTxgecuDcMZV/Iq8=";
+  mvnHash = "sha256-QZyOoUc4scw7PJ2dA7I7RsEmhQOgnJ8pYmd4NAc1x5Y=";
 
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 
