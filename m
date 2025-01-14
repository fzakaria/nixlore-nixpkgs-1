From: "Matthieu Coudron" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update doc/languages-frameworks/neovim.section.md
Date: Tue, 14 Jan 2025 18:39:38 +0000
Message-ID: <373805.patch.2dfeff17814c@nixpkgs.nixlore.dev>
In-Reply-To: <373805@nixpkgs.nixlore.dev>
References: <373805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373805/commits/2dfeff17814c5264f851785e3316018c8e0e4082
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 doc/languages-frameworks/neovim.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index 675248f2661d..536b57ec9655 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -28,7 +28,7 @@ neovim.override {
       # See examples below on how to use custom packages.
       start = [ ];
       # If a Vim plugin has a dependency that is not explicitly listed in
-      # opt that dependency will always be added to start to avoid confusion.
+      # `opt`, that dependency will always be added to `start` to avoid confusion.
       opt = [ ];
     };
   };
