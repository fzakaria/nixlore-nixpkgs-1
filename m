From: "pongo1231" <pongo1999712@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] distrobox: hardcode source repo name
Date: Mon, 20 Nov 2023 19:28:35 +0000
Message-ID: <268800.patch.3755aefcb911@nixpkgs.nixlore.dev>
In-Reply-To: <268800@nixpkgs.nixlore.dev>
References: <268800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268800/commits/3755aefcb91129fcab9608f2864d2b77781ce685
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/distrobox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/distrobox/default.nix b/pkgs/applications/virtualization/distrobox/default.nix
index 6f5dda0b9260..912117a016ed 100644
--- a/pkgs/applications/virtualization/distrobox/default.nix
+++ b/pkgs/applications/virtualization/distrobox/default.nix
@@ -6,7 +6,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "89luca89";
-    repo = finalAttrs.pname;
+    repo = "distrobox";
     rev = finalAttrs.version;
     hash = "sha256-UWrXpb20IHcwadPpwbhSjvOP1MBXic5ay+nP+OEVQE4=";
   };
