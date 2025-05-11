From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] step-ca: Set mainProgram
Date: Sun, 11 May 2025 09:11:50 +0000
Message-ID: <406117.patch.c18e321f5391@nixpkgs.nixlore.dev>
In-Reply-To: <406117@nixpkgs.nixlore.dev>
References: <406117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406117/commits/c18e321f5391797efb410d064cae4c3a29e53316
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added to avoid lib.getExe showing warnings.
---
 pkgs/by-name/st/step-ca/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/step-ca/package.nix b/pkgs/by-name/st/step-ca/package.nix
index d0a241f2606c..6ee922e90865 100644
--- a/pkgs/by-name/st/step-ca/package.nix
+++ b/pkgs/by-name/st/step-ca/package.nix
@@ -63,6 +63,7 @@ buildGoModule rec {
     homepage = "https://smallstep.com/certificates/";
     changelog = "https://github.com/smallstep/certificates/releases/tag/v${version}";
     license = licenses.asl20;
+    mainProgram = "step-ca";
     maintainers = with maintainers; [
       cmcdragonkai
       techknowlogick
