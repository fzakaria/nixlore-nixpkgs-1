From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] moosefs: add markuskowa to maintainers
Date: Thu, 03 Oct 2024 15:33:47 +0000
Message-ID: <346193.patch.8bfd0bc8e0f1@nixpkgs.nixlore.dev>
In-Reply-To: <346193@nixpkgs.nixlore.dev>
References: <346193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346193/commits/8bfd0bc8e0f1fea49e44619b8f8864ba65d7b278
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/moosefs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/moosefs/default.nix b/pkgs/tools/filesystems/moosefs/default.nix
index 92a55f510f2d..4911866fb4c7 100644
--- a/pkgs/tools/filesystems/moosefs/default.nix
+++ b/pkgs/tools/filesystems/moosefs/default.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation rec {
     description = "Open Source, Petabyte, Fault-Tolerant, Highly Performing, Scalable Network Distributed File System";
     platforms = platforms.unix;
     license = licenses.gpl2Only;
-    maintainers = [ maintainers.mfossen ];
+    maintainers = with maintainers; [ mfossen markuskowa ];
   };
 }
