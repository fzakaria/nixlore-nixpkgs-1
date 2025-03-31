From: "Robbe Van Petegem" <git@robbevp.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruby_3_2: 3.2.6 -> 3.2.8
Date: Mon, 31 Mar 2025 06:23:57 +0000
Message-ID: <394813.patch.a5508e29a40d@nixpkgs.nixlore.dev>
In-Reply-To: <394813@nixpkgs.nixlore.dev>
References: <394813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394813/commits/a5508e29a40d7b15d82dabdf5c05d120039e66db
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92248bd873bfe06aa61d0d42b6891433fb4a6fb2)
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 817341144b0c..a1b45845e8dc 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -429,8 +429,8 @@ in
   };
 
   ruby_3_2 = generic {
-    version = rubyVersion "3" "2" "6" "";
-    hash = "sha256-2ctl7N8/GGaWOfJji2M3ntb7sX2Trk5ybU6yv2ikg3A=";
+    version = rubyVersion "3" "2" "8" "";
+    hash = "sha256-d6zdjPu+H45XO15lNuA8UQPfmJ3AX6aMcPARgzw1YHU=";
     cargoHash = "sha256-6du7RJo0DH+eYMOoh3L31F3aqfR5+iG1iKauSV1uNcQ=";
   };
 
