From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ox: fix GPL variants from "only" to "plus"
Date: Mon, 20 Jan 2025 07:15:52 +0000
Message-ID: <375259.patch.945d303d529b@nixpkgs.nixlore.dev>
In-Reply-To: <375259@nixpkgs.nixlore.dev>
References: <375259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375259/commits/945d303d529b05b93767e276b28a39b5fd04eb23
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They clarified in the License header

"(at your option) any later version"

https://github.com/curlpipe/ox/blob/4a2ef2521c983d67c6aaf0796673a73791fdca95/LICENSE#L299

https://spdx.org/licenses/GPL-2.0-only.html
https://spdx.org/licenses/GPL-2.0-or-later.html
---
 pkgs/by-name/ox/ox/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ox/ox/package.nix b/pkgs/by-name/ox/ox/package.nix
index 06b57513a983..38e1fb886da6 100644
--- a/pkgs/by-name/ox/ox/package.nix
+++ b/pkgs/by-name/ox/ox/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
     description = "Independent Rust text editor that runs in your terminal";
     homepage = "https://github.com/curlpipe/ox";
     changelog = "https://github.com/curlpipe/ox/releases/tag/${version}";
-    license = licenses.gpl2Only;
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [
       moni
       kachick
