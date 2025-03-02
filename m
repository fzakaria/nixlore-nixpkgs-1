From: "Manuel Mendez" <708570+mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild-ng: Fix typo in README
Date: Sun, 02 Mar 2025 23:00:05 +0000
Message-ID: <386503.patch.bc28b6b4f6ed@nixpkgs.nixlore.dev>
In-Reply-To: <386503@nixpkgs.nixlore.dev>
References: <386503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386503/commits/bc28b6b4f6ed35bcea11dfd4480bd5dec43435d8
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dare is a positive and does not reflect the bash based nixos-rebuild, dire fits that old code base better
---
 pkgs/by-name/ni/nixos-rebuild-ng/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
index 52df11d42400..460888b77d7b 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/README.md
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
@@ -5,7 +5,7 @@ Work-in-Progress rewrite of
 
 ## Why the rewrite?
 
-The current state of `nixos-rebuild` is dare: it is one of the most critical
+The current state of `nixos-rebuild` is dire: it is one of the most critical
 piece of code we have in NixOS, but it has tons of issues:
 - The code is written in Bash, and while this by itself is not necessary bad,
   it means that it is difficult to do refactorings due to the lack of tooling
