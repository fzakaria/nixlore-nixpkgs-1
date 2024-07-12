From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: add marcusramberg as maintainer
Date: Fri, 12 Jul 2024 10:53:25 +0000
Message-ID: <326530.patch.60f9477921e4@nixpkgs.nixlore.dev>
In-Reply-To: <326530@nixpkgs.nixlore.dev>
References: <326530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326530/commits/60f9477921e4bbfcb07fa7d1c2ec00fdea14acd6
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index 52754219efbf..9d19d13af8a1 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -95,6 +95,7 @@ let
     maintainers = with maintainers; [
       euank
       mic92
+      marcusramberg
       superherointj
       wrmilling
       yajo
