From: "Robbe Van Petegem" <git@robbevp.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruby_3_2: 3.2.6 -> 3.2.8
Date: Wed, 26 Mar 2025 14:12:30 +0000
Message-ID: <393396.patch.92248bd873bf@nixpkgs.nixlore.dev>
In-Reply-To: <393396@nixpkgs.nixlore.dev>
References: <393396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393396/commits/92248bd873bfe06aa61d0d42b6891433fb4a6fb2
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index ac3c77637398..aea66b0c431e 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -430,8 +430,8 @@ in
   };
 
   ruby_3_2 = generic {
-    version = rubyVersion "3" "2" "6" "";
-    hash = "sha256-2ctl7N8/GGaWOfJji2M3ntb7sX2Trk5ybU6yv2ikg3A=";
+    version = rubyVersion "3" "2" "8" "";
+    hash = "sha256-d6zdjPu+H45XO15lNuA8UQPfmJ3AX6aMcPARgzw1YHU=";
     cargoHash = "sha256-CMVx5/+ugDNEuLAvyPN0nGHwQw6RXyfRsMO9I+kyZpk=";
   };
 
