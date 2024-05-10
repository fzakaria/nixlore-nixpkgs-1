From: "Charles Hall" <charles@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] engage: update urls
Date: Fri, 10 May 2024 03:20:35 +0000
Message-ID: <310494.patch.20c5b20d0cae@nixpkgs.nixlore.dev>
In-Reply-To: <310494@nixpkgs.nixlore.dev>
References: <310494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310494/commits/20c5b20d0cae1068c971e76e168a398b067eff77
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/engage/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/engage/package.nix b/pkgs/by-name/en/engage/package.nix
index 7592292b9167..4d7cfc5bcdd1 100644
--- a/pkgs/by-name/en/engage/package.nix
+++ b/pkgs/by-name/en/engage/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage {
   inherit pname version;
 
   src = fetchFromGitLab {
-    domain = "or.computer.surgery";
+    domain = "gitlab.computer.surgery";
     owner = "charles";
     repo = pname;
     rev = "v${version}";
@@ -40,8 +40,8 @@ rustPlatform.buildRustPackage {
   meta = {
     description = "A task runner with DAG-based parallelism";
     mainProgram = "engage";
-    homepage = "https://or.computer.surgery/charles/engage";
-    changelog = "https://or.computer.surgery/charles/engage/-/blob/v${version}/CHANGELOG.md";
+    homepage = "https://gitlab.computer.surgery/charles/engage";
+    changelog = "https://gitlab.computer.surgery/charles/engage/-/blob/v${version}/CHANGELOG.md";
     license = with lib.licenses; [ asl20 mit ];
     maintainers = with lib.maintainers; [ CobaltCause ];
   };
