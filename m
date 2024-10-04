From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] kyua: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:10 +0000
Message-ID: <346488.patch.289d14bb07ff@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/289d14bb07ff52e608d87e72debb14765fd74071
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ky/kyua/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ky/kyua/package.nix b/pkgs/by-name/ky/kyua/package.nix
index bec61ceeb4b5..c3d4b7fc49b1 100644
--- a/pkgs/by-name/ky/kyua/package.nix
+++ b/pkgs/by-name/ky/kyua/package.nix
@@ -111,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Testing framework for infrastructure software";
     homepage = "https://github.com/freebsd/kyua/";
+    changelog = "https://github.com/freebsd/kyua/blob/master/NEWS.md";
     license = lib.licenses.bsd3;
     mainProgram = "kyua";
     maintainers = with lib.maintainers; [ reckenrode ];
