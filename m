From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc/rl-2511: document removal of google-chrome.desktop
Date: Sun, 18 May 2025 09:30:18 +0000
Message-ID: <408304.patch.792214d25304@nixpkgs.nixlore.dev>
In-Reply-To: <408304@nixpkgs.nixlore.dev>
References: <408304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408304/commits/792214d253045316b4c3c5d23a9d973a944cb824
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 2eeaff371d16..957561b8abca 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -16,6 +16,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `google-chrome`: `google-chrome.desktop` has been removed in favor of `com.google.Chrome.desktop`, which matches the application ID used by XDG desktop portal.
+
 - The `services.polipo` module has been removed as `polipo` is unmaintained and archived upstream.
 
 ## Other Notable Changes {#sec-release-25.11-notable-changes}
