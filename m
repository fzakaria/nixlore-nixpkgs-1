From: "Thomas Laich" <thomaslaich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonfmt: add mainProgram entrypoint
Date: Sun, 18 Feb 2024 21:55:58 +0000
Message-ID: <289853.patch.bc1a2310994e@nixpkgs.nixlore.dev>
In-Reply-To: <289853@nixpkgs.nixlore.dev>
References: <289853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289853/commits/bc1a2310994e91e09bf5b9177dc1ecd03cc575f7
X-GitHub-Login: thomaslaich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/jsonfmt/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/jsonfmt/default.nix b/pkgs/development/tools/misc/jsonfmt/default.nix
index e11828df7f59..e098c8feea8f 100644
--- a/pkgs/development/tools/misc/jsonfmt/default.nix
+++ b/pkgs/development/tools/misc/jsonfmt/default.nix
@@ -36,5 +36,6 @@ buildGoModule rec {
     changelog = "https://github.com/caarlos0/jsonfmt/releases/tag/${src.rev}";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda ];
+    mainProgram = "jsonfmt";
   };
 }
