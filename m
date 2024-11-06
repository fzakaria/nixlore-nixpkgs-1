From: "Nishimara" <me@nishimara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: remove 'simply'
Date: Wed, 06 Nov 2024 09:13:10 +0000
Message-ID: <353976.patch.36745c6b8106@nixpkgs.nixlore.dev>
In-Reply-To: <353976@nixpkgs.nixlore.dev>
References: <353976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353976/commits/36745c6b81064c29682ad83e2e4596854e75ad4c
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as #266434
---
 maintainers/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index de2b5527bf68..118356a5168f 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -174,4 +174,4 @@ are available under `./scripts/`.  See its [README](./scripts/README.md)
 for further information.
 
 # nixpkgs-merge-bot
-To streamline autoupdates, leverage the nixpkgs-merge-bot by simply commenting `@NixOS/nixpkgs-merge-bot merge` if the package resides in pkgs-by-name and the commenter is among the package maintainers. The bot ensures that all ofborg checks, except for darwin, are successfully completed before merging the pull request. Should the checks still be underway, the bot patiently waits for ofborg to finish before attempting the merge again.
+To streamline autoupdates, leverage the nixpkgs-merge-bot by commenting `@NixOS/nixpkgs-merge-bot merge` if the package resides in pkgs-by-name and the commenter is among the package maintainers. The bot ensures that all ofborg checks, except for darwin, are successfully completed before merging the pull request. Should the checks still be underway, the bot patiently waits for ofborg to finish before attempting the merge again.
