From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rssguard: add maintainer tebriel
Date: Thu, 02 Jan 2025 21:55:08 +0000
Message-ID: <370389.patch.160c5e2cb28e@nixpkgs.nixlore.dev>
In-Reply-To: <370389@nixpkgs.nixlore.dev>
References: <370389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370389/commits/160c5e2cb28e27675c63193638fa3c7baf4a8a8a
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/feedreaders/rssguard/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/feedreaders/rssguard/default.nix b/pkgs/applications/networking/feedreaders/rssguard/default.nix
index 4ad3f4950003..f12635ae8592 100644
--- a/pkgs/applications/networking/feedreaders/rssguard/default.nix
+++ b/pkgs/applications/networking/feedreaders/rssguard/default.nix
@@ -46,6 +46,9 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/martinrotter/rssguard/releases/tag/${version}";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ jluttine ];
+    maintainers = with maintainers; [
+      jluttine
+      tebriel
+    ];
   };
 }
