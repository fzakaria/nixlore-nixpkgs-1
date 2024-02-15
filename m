From: "Ryze312" <50497128+ryze312@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ff2mpv-rust: add ryze as a maintainer
Date: Thu, 15 Feb 2024 07:22:43 +0000
Message-ID: <288973.patch.6821c0c23cc5@nixpkgs.nixlore.dev>
In-Reply-To: <288973@nixpkgs.nixlore.dev>
References: <288973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288973/commits/6821c0c23cc5895fec25a3d367e2f8c9cdc4b014
X-GitHub-Login: ryze312
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ff2mpv-rust/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ff/ff2mpv-rust/package.nix b/pkgs/by-name/ff/ff2mpv-rust/package.nix
index bbc7f303f1d3..fba714ed0f1e 100644
--- a/pkgs/by-name/ff/ff2mpv-rust/package.nix
+++ b/pkgs/by-name/ff/ff2mpv-rust/package.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
     description = "Native messaging host for ff2mpv written in Rust";
     homepage = "https://github.com/ryze312/ff2mpv-rust";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ arthsmn ];
+    maintainers = with maintainers; [ arthsmn ryze ];
     mainProgram = "ff2mpv-rust";
   };
 }
