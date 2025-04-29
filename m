From: "Will Gordon" <wgordon@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add darwin support to kanidm package
Date: Tue, 29 Apr 2025 01:31:57 +0000
Message-ID: <402699.patch.4bd3e9cea7da@nixpkgs.nixlore.dev>
In-Reply-To: <402699@nixpkgs.nixlore.dev>
References: <402699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402699/commits/4bd3e9cea7dac9d9acff60ae8c0611db8890001d
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
index 9b9a95df57c3..34ce17b4ecd4 100644
--- a/pkgs/by-name/ka/kanidm/generic.nix
+++ b/pkgs/by-name/ka/kanidm/generic.nix
@@ -166,7 +166,7 @@ rustPlatform.buildRustPackage rec {
       description = "Simple, secure and fast identity management platform";
       homepage = "https://github.com/kanidm/kanidm";
       license = licenses.mpl20;
-      platforms = platforms.linux;
+      platforms = platforms.linux ++ platforms.darwin;
       maintainers = with maintainers; [
         adamcstephens
         Flakebi
