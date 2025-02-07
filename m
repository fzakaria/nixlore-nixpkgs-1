From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agorakit: switch to tag
Date: Fri, 07 Feb 2025 13:36:01 +0000
Message-ID: <380093.patch.0acd0550648a@nixpkgs.nixlore.dev>
In-Reply-To: <380093@nixpkgs.nixlore.dev>
References: <380093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380093/commits/0acd0550648a8f97dfbe880445d1736ee6affad9
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agorakit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ag/agorakit/package.nix b/pkgs/by-name/ag/agorakit/package.nix
index b8cfe9617e3d..2ab64d81b584 100644
--- a/pkgs/by-name/ag/agorakit/package.nix
+++ b/pkgs/by-name/ag/agorakit/package.nix
@@ -12,7 +12,7 @@ php.buildComposerProject2 (finalAttrs: {
   src = fetchFromGitHub {
     owner = finalAttrs.pname;
     repo = finalAttrs.pname;
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     sha256 = "sha256-6T7AksvBxUpv8TkPicnlCE5KZS/ydPB5Bq1MJcWoZds=";
   };
 
