From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rssguard: add maintainer tebriel
Date: Sat, 21 Dec 2024 22:19:27 +0000
Message-ID: <367224.patch.2f97e6562e6b@nixpkgs.nixlore.dev>
In-Reply-To: <367224@nixpkgs.nixlore.dev>
References: <367224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367224/commits/2f97e6562e6b56b4900cde9c6c8bed4f66fafc07
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/feedreaders/rssguard/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/feedreaders/rssguard/default.nix b/pkgs/applications/networking/feedreaders/rssguard/default.nix
index ea7272336557..c65188fc4e0f 100644
--- a/pkgs/applications/networking/feedreaders/rssguard/default.nix
+++ b/pkgs/applications/networking/feedreaders/rssguard/default.nix
@@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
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
