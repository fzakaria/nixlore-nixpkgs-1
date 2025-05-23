From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-render-docs: Suggest redirects is a command
Date: Fri, 23 May 2025 16:15:50 +0000
Message-ID: <410219.patch.9225715a2320@nixpkgs.nixlore.dev>
In-Reply-To: <410219@nixpkgs.nixlore.dev>
References: <410219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410219/commits/9225715a2320abf8db95cc2e01ae771db3c2929f
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-render-docs/src/nixos_render_docs/redirects.py  | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index 06049497344c..ba338edeb17a 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -58,16 +58,16 @@ Keys of the redirects mapping must correspond to some identifier in the source.
 This can happen when an identifier was added, renamed, or removed.
 
     Added new content?
-        redirects add-content ❬identifier❭ ❬path❭
+        $ redirects add-content ❬identifier❭ ❬path❭
 
     Moved existing content to a different output path?
-        redirects move-content ❬identifier❭ ❬path❭
+        $ redirects move-content ❬identifier❭ ❬path❭
 
     Renamed existing identifiers?
-        redirects rename-identifier ❬old-identifier❭ ❬new-identifier❭
+        $ redirects rename-identifier ❬old-identifier❭ ❬new-identifier❭
 
     Removed content? Redirect to alternatives or relevant release notes.
-        redirects remove-and-redirect ❬identifier❭ ❬target-identifier❭
+        $ redirects remove-and-redirect ❬identifier❭ ❬target-identifier❭
 
     NOTE: Run `nix-shell doc` or `nix-shell nixos/doc/manual` to make this command available.
 """)
