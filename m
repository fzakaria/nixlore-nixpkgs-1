From: "kanielrkirby" <77940607+kanielrkirby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/go/goread/package.nix
Date: Wed, 10 Apr 2024 22:55:05 +0000
Message-ID: <303237.patch.9283eaf699dc@nixpkgs.nixlore.dev>
In-Reply-To: <303237@nixpkgs.nixlore.dev>
References: <303237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303237/commits/9283eaf699dcda61c6d03c9562ac6c02f8adad52
X-GitHub-Login: kanielrkirby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/go/goread/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
index aa1f5e5f3c74..269076bf46ad 100644
--- a/pkgs/by-name/go/goread/package.nix
+++ b/pkgs/by-name/go/goread/package.nix
@@ -26,7 +26,7 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ kanielrkirby ];
     mainProgram = "goread";
-    descriptionLong = ''
+    longDescription = ''
       goread is an RSS/Atom feed reader for the terminal. It allows you to categorize and follow feeds and read articles right in the commandline! It's accompanied by a beautiful TUI made with bubble tea. Features include:
       - Categorizing feeds
       - Downloading articles for later use
