From: "Supa" <36031171+0Supa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chatterino7: add supa as a maintainer
Date: Tue, 15 Apr 2025 10:23:27 +0000
Message-ID: <398826.patch.187d9c641e7e@nixpkgs.nixlore.dev>
In-Reply-To: <398826@nixpkgs.nixlore.dev>
References: <398826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398826/commits/187d9c641e7eda152d1e2cf5d967325e30a4e0d6
X-GitHub-Login: Julia-Roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatterino7/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chatterino7/package.nix b/pkgs/by-name/ch/chatterino7/package.nix
index 3673d8022322..f17e42132621 100644
--- a/pkgs/by-name/ch/chatterino7/package.nix
+++ b/pkgs/by-name/ch/chatterino7/package.nix
@@ -41,7 +41,10 @@
         changelog = "https://github.com/SevenTV/chatterino7/blob/${finalAttrs.src.rev}/CHANGELOG.c7.md";
         license = lib.licenses.mit;
         platforms = lib.platforms.unix;
-        maintainers = with lib.maintainers; [ marie ];
+        maintainers = with lib.maintainers; [
+          marie
+          supa
+        ];
       };
     }
   )
