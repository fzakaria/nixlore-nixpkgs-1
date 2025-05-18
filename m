From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/rl-2511: document removal of google-chrome.desktop
Date: Sun, 18 May 2025 09:30:17 +0000
Message-ID: <408304.patch.7757acd0ba3c@nixpkgs.nixlore.dev>
In-Reply-To: <408304@nixpkgs.nixlore.dev>
References: <408304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408304/commits/7757acd0ba3c7ed099204b253ee6bc7e7c32ddba
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index fc523bcae14b..005f863eaae9 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -23,8 +23,7 @@
 
 ### Breaking changes {#sec-nixpkgs-release-25.11-lib-breaking}
 
-- Create the first release note entry in this section!
-
+- `google-chrome`: `google-chrome.desktop` has been removed in favor of `com.google.Chrome.desktop`, which matches the application ID used by XDG desktop portal.
 
 ### Deprecations {#sec-nixpkgs-release-25.11-lib-deprecations}
 
@@ -34,4 +33,3 @@
 ### Additions and Improvements {#sec-nixpkgs-release-25.11-lib-additions-improvements}
 
 - Create the first release note entry in this section!
-
