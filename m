From: "Laurent Meunier" <laurent@deltalima.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] opentrack: use hash instead of sha256
Date: Sun, 20 Oct 2024 08:32:17 +0000
Message-ID: <349971.patch.cc65309004f3@nixpkgs.nixlore.dev>
In-Reply-To: <349971@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971/commits/cc65309004f3c6284ea35b05ecd85375a6660926
X-GitHub-Login: lmeunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/opentrack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
index 9546e89ce4d7..43c24902fbdf 100644
--- a/pkgs/applications/misc/opentrack/default.nix
+++ b/pkgs/applications/misc/opentrack/default.nix
@@ -37,7 +37,7 @@ in
       owner = "opentrack";
       repo = "opentrack";
       rev = "opentrack-${version}";
-      sha256 = "sha256-C0jLS55DcLJh/e5yM8kLG7fhhKvBNllv5HkfCWRIfc4=";
+      hash = "sha256-C0jLS55DcLJh/e5yM8kLG7fhhKvBNllv5HkfCWRIfc4=";
     };
 
     patches = [
@@ -69,7 +69,7 @@ in
         exec = "opentrack";
         icon = fetchurl {
           url = "https://github.com/opentrack/opentrack/raw/opentrack-${version}/gui/images/opentrack.png";
-          sha256 = "0d114zk78f7nnrk89mz4gqn7yk3k71riikdn29w6sx99h57f6kgn";
+          hash = "sha256-9k3jToEpdW14ErbNGHM4c0x/LH7k14RmtvY4dOYnITQ=";
         };
         desktopName = name;
         genericName = "Head tracking software";
