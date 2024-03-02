From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspberrypifw: stable_20231123 -> stable20240124
Date: Sat, 02 Mar 2024 06:36:30 +0000
Message-ID: <292739.patch.12242a17689a@nixpkgs.nixlore.dev>
In-Reply-To: <292739@nixpkgs.nixlore.dev>
References: <292739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292739/commits/12242a17689a900645332a409e8e72596217407b
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/raspberrypi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
index 0aea94bca067..1dbc78d52548 100644
--- a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
@@ -6,13 +6,13 @@ stdenvNoCC.mkDerivation rec {
   # raspberrypi/firmware no longers tag the releases. However, since each commit
   # on the stable branch corresponds to a tag in raspberrypi/linux repo, we
   # assume they are cut together.
-  version = "stable_20231123";
+  version = "stable_20240124";
 
   src = fetchFromGitHub {
     owner = "raspberrypi";
     repo = "firmware";
-    rev = "524247ac6d8b1f4ddd53730e978a70c76a320bd6";
-    hash = "sha256-rESwkR7pc5MTwIZ8PaMUPXuzxfv+jVpdRp8ijvxHGcg=";
+    rev = "d4a1760a76873c467e99a5a27f98815e65fb9a55";
+    hash = "sha256-uJvffgqeaet219tiWlh9rdOauXxgwoLfQSYCjn8LT0U=";
   };
 
   installPhase = ''
