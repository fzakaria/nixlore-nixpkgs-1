From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chromium: 124.0.6367.201 -> 124.0.6367.207
Date: Tue, 14 May 2024 12:46:48 +0000
Message-ID: <311645.patch.78f81a72be24@nixpkgs.nixlore.dev>
In-Reply-To: <311645@nixpkgs.nixlore.dev>
References: <311645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311645/commits/78f81a72be24d342fc6790871c92309753c09d8d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2024/05/stable-channel-update-for-desktop_13.html

This update includes 1 security fix. Google is aware that an exploit for
CVE-2024-4761 exists in the wild.

CVEs:
CVE-2024-4761

(cherry picked from commit 331571e31391985d826d3b0856576b7e400026e7)
---
 .../networking/browsers/chromium/upstream-info.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.nix b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
index b67f9d49bf98..b3758b5abf82 100644
--- a/pkgs/applications/networking/browsers/chromium/upstream-info.nix
+++ b/pkgs/applications/networking/browsers/chromium/upstream-info.nix
@@ -15,8 +15,8 @@
         version = "2024-03-14";
       };
     };
-    hash = "sha256-nSI+tkJxOedMtYgtiqW37v0ZjgxxU5o/0sH9bPAchBg=";
-    version = "124.0.6367.201";
+    hash = "sha256-IeIWk4y1dufEnhxqvZbQlFVD8dsoceysiEHqJ2G4Oz8=";
+    version = "124.0.6367.207";
   };
   ungoogled-chromium = {
     deps = {
