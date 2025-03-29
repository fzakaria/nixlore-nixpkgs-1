From: "Morteza NourelahiAlamdari" <m@0t1.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix wait4x repository reference
Date: Sat, 29 Mar 2025 17:08:04 +0000
Message-ID: <394374.patch.550270ca1111@nixpkgs.nixlore.dev>
In-Reply-To: <394374@nixpkgs.nixlore.dev>
References: <394374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394374/commits/550270ca1111a0a97c8671df701ef755629c5750
X-GitHub-Login: mortymacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wait4x/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wait4x/package.nix b/pkgs/by-name/wa/wait4x/package.nix
index dfcecd106095..7b531ed4fd84 100644
--- a/pkgs/by-name/wa/wait4x/package.nix
+++ b/pkgs/by-name/wa/wait4x/package.nix
@@ -11,7 +11,7 @@ buildGoModule {
   inherit pname version;
 
   src = fetchFromGitHub {
-    owner = "atkrad";
+    owner = "wait4x";
     repo = pname;
     rev = "v${version}";
     hash = "sha256-UVs8tCOgPU/IwM3Z3/ehFnAbHTSOHGAO9VpcB/NItGM=";
@@ -24,7 +24,7 @@ buildGoModule {
 
   meta = with lib; {
     description = "Wait4X allows you to wait for a port or a service to enter the requested state";
-    homepage = "https://github.com/atkrad/wait4x";
+    homepage = "https://github.com/wait4x/wait4x";
     license = licenses.asl20;
     maintainers = with maintainers; [ jfvillablanca ];
     mainProgram = "wait4x";
