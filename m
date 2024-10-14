From: "Abdennour Zahaf" <zfnori@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubstaff: symlink HubstaffCLI binary
Date: Mon, 14 Oct 2024 17:09:31 +0000
Message-ID: <348575.patch.113c82de3388@nixpkgs.nixlore.dev>
In-Reply-To: <348575@nixpkgs.nixlore.dev>
References: <348575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348575/commits/113c82de3388a7926f4efc5caa3c7b5cd7862a1f
X-GitHub-Login: abdennourzahaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hubstaff/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/hubstaff/default.nix b/pkgs/applications/misc/hubstaff/default.nix
index 0c457655c44c..e642cecf69d6 100644
--- a/pkgs/applications/misc/hubstaff/default.nix
+++ b/pkgs/applications/misc/hubstaff/default.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation {
     done
 
     ln -s $opt/x86_64/HubstaffClient.bin.x86_64 $out/bin/HubstaffClient
+    ln -s $opt/x86_64/HubstaffCLI.bin.x86_64 $out/bin/HubstaffCLI
 
     # Why is this needed? SEGV otherwise.
     ln -s $opt/data/resources $opt/x86_64/resources
