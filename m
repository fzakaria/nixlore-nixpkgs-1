From: "Dag Harju" <dagharju@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] overwitch-gtk: init at 1.0
Date: Wed, 22 Nov 2023 20:46:15 +0000
Message-ID: <269278.patch.957fa8e4da76@nixpkgs.nixlore.dev>
In-Reply-To: <269278@nixpkgs.nixlore.dev>
References: <269278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269278/commits/957fa8e4da769a844224c942ea3c4dd5225ced03
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5945cce06737..a260b7294e8a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24456,6 +24456,8 @@ with pkgs;
 
   overwitch = callPackage ../applications/audio/overwitch { withGui = false; };
 
+  overwitch-gtk = res.overwitch.override { withGui = true; };
+
   osinfo-db = callPackage ../data/misc/osinfo-db { };
   osinfo-db-tools = callPackage ../tools/misc/osinfo-db-tools { };
 
