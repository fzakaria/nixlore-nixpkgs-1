From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.localtuya: 5.2.1 -> 5.2.2
Date: Wed, 28 Aug 2024 17:12:03 +0000
Message-ID: <337980.patch.060ad743acf8@nixpkgs.nixlore.dev>
In-Reply-To: <337980@nixpkgs.nixlore.dev>
References: <337980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337980/commits/060ad743acf87c6d330d86ae9df433a90f60ad94
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/localtuya/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/localtuya/default.nix b/pkgs/servers/home-assistant/custom-components/localtuya/default.nix
index eb76a791b33a..8773f981e45f 100644
--- a/pkgs/servers/home-assistant/custom-components/localtuya/default.nix
+++ b/pkgs/servers/home-assistant/custom-components/localtuya/default.nix
@@ -6,13 +6,13 @@
 buildHomeAssistantComponent rec {
   owner = "rospogrigio";
   domain = "localtuya";
-  version = "5.2.1";
+  version = "5.2.2";
 
   src = fetchFromGitHub {
     owner = "rospogrigio";
     repo = "localtuya";
     rev = "v${version}";
-    hash = "sha256-hA/1FxH0wfM0jz9VqGCT95rXlrWjxV5oIkSiBf0G0ac=";
+    hash = "sha256-GexGUu4hevRDGF7gv7Jklr5YZJV+QH3kZN7p+eK9HlM=";
   };
 
   meta = with lib; {
