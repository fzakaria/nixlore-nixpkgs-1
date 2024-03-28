From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] zulip: Set meta.mainProgram
Date: Thu, 28 Mar 2024 21:40:28 +0000
Message-ID: <299848.patch.52bb020d6ae7@nixpkgs.nixlore.dev>
In-Reply-To: <299848@nixpkgs.nixlore.dev>
References: <299848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299848/commits/52bb020d6ae79a71498b77a610e7ff7f1a9031b2
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
(cherry picked from commit 4f8fe556e2cefc289dd863aafa6674a5d63c39cb)
---
 .../applications/networking/instant-messengers/zulip/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/instant-messengers/zulip/default.nix b/pkgs/applications/networking/instant-messengers/zulip/default.nix
index 0e7a481eb09b..d2509990ff60 100644
--- a/pkgs/applications/networking/instant-messengers/zulip/default.nix
+++ b/pkgs/applications/networking/instant-messengers/zulip/default.nix
@@ -37,5 +37,6 @@ in appimageTools.wrapType2 {
     license = licenses.asl20;
     maintainers = with maintainers; [ andersk jonafato ];
     platforms = [ "x86_64-linux" ];
+    mainProgram = "zulip";
   };
 }
