From: "Rishik Yalamanchili" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bottles: 51.13 -> 51.15
Date: Thu, 19 Dec 2024 06:40:56 +0000
Message-ID: <366437.patch.3e82231b5030@nixpkgs.nixlore.dev>
In-Reply-To: <366437@nixpkgs.nixlore.dev>
References: <366437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366437/commits/3e82231b50302d8db6d6f2fdc3ae8aa310f5a07e
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bottles/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
index c6aa927e1c02..f29f86beb962 100644
--- a/pkgs/applications/misc/bottles/default.nix
+++ b/pkgs/applications/misc/bottles/default.nix
@@ -1,4 +1,4 @@
-{
+{ 
   lib,
   fetchFromGitHub,
   python3Packages,
