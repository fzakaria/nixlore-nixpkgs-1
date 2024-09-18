From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/39] telegram-desktop.tg_owt: 0-unstable-2024-07-30 -> 0-unstable-2024-08-02
Date: Wed, 18 Sep 2024 12:11:15 +0000
Message-ID: <342783.patch.0ad948d7a488@nixpkgs.nixlore.dev>
In-Reply-To: <342783@nixpkgs.nixlore.dev>
References: <342783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342783/commits/0ad948d7a488f32d40fa274ba4c4d16e8781312e
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/desktop-app/tg_owt/compare/e9d103e2480e0983bf464debc371b049cdd83648...c425281150317753d7bc5182c6572abe20f9a784
(cherry picked from commit 2e0f3715ea35fc16cae8789204dbe4955855e49f)
---
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index a552a6da7fde..20ec6f33c200 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation {
   pname = "tg_owt";
-  version = "0-unstable-2024-07-30";
+  version = "0-unstable-2024-08-02";
 
   src = fetchFromGitHub {
     owner = "desktop-app";
     repo = "tg_owt";
-    rev = "e9d103e2480e0983bf464debc371b049cdd83648";
-    sha256 = "sha256-EbxQ5JozZM7z9e9ELcqZpuX9rxbk7BrOBM7FRj8T1ec=";
+    rev = "c425281150317753d7bc5182c6572abe20f9a784";
+    sha256 = "sha256-EHQyGE2S2F2UqNl7VDb38pcdv3amm8lGqWZds5ZoHRE=";
     fetchSubmodules = true;
   };
 
