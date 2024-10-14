From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kubent: add meta.changelog
Date: Mon, 14 Oct 2024 15:19:21 +0000
Message-ID: <348553.patch.9ec4be8cea81@nixpkgs.nixlore.dev>
In-Reply-To: <348553@nixpkgs.nixlore.dev>
References: <348553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348553/commits/9ec4be8cea81d31b57d97f221364e342d67a9dd5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ku/kubent/package.nix b/pkgs/by-name/ku/kubent/package.nix
index df26d5e2cb50..c49a00940220 100644
--- a/pkgs/by-name/ku/kubent/package.nix
+++ b/pkgs/by-name/ku/kubent/package.nix
@@ -35,6 +35,7 @@ buildGoModule rec {
 
   meta = {
     description = "Easily check your cluster for use of deprecated APIs";
+    changelog = "https://github.com/doitintl/kube-no-trouble/releases/tag/${version}";
     homepage = "https://github.com/doitintl/kube-no-trouble";
     license = lib.licenses.mit;
     mainProgram = "kubent";
