From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:37 +0000
Message-ID: <288975.patch.b52ab314d095@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/b52ab314d09551aa17386df90efb8c9eaeac1aea
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b36b4132b3c2..d79d943697cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41925,4 +41925,6 @@ with pkgs;
   insulator2 = callPackage ../applications/misc/insulator2 {};
 
   animdl = python3Packages.callPackage ../applications/video/animdl { };
+
+  ophcrack = libsForQt5.callPackage ../tools/security/ophcrack
 }
