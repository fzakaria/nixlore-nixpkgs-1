From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING.md: fix link to formt-check workflow
Date: Sat, 17 May 2025 09:41:44 +0000
Message-ID: <407867.patch.f15ca0f2a799@nixpkgs.nixlore.dev>
In-Reply-To: <407867@nixpkgs.nixlore.dev>
References: <407867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407867/commits/f15ca0f2a799316554e73b6eccaee9940b4f5255
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CONTRIBUTING.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index ca89ca3854a2..8636219cc9ad 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -533,7 +533,7 @@ Names of files and directories should be in lowercase, with dashes between words
 
 ### Formatting
 
-CI [enforces](./.github/workflows/check-nix-format.yml) all Nix files to be
+CI [enforces](./.github/workflows/check-format.yml) all Nix files to be
 formatted using the [official Nix formatter](https://github.com/NixOS/nixfmt).
 
 You can ensure this locally using either of these commands:
