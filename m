From: "Fritz Otlinghaus" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add section about nixpkgs-merge-bot
Date: Sat, 20 Apr 2024 13:33:27 +0000
Message-ID: <305555.patch.947478dee5e3@nixpkgs.nixlore.dev>
In-Reply-To: <305555@nixpkgs.nixlore.dev>
References: <305555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305555/commits/947478dee5e31a77655d63645d6bd93341de0feb
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/README.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/maintainers/README.md b/maintainers/README.md
index 848cb9fed9b5..de2b5527bf68 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -172,3 +172,6 @@ to the team without an approval by at least one existing member.
 Various utility scripts, which are mainly useful for nixpkgs maintainers,
 are available under `./scripts/`.  See its [README](./scripts/README.md)
 for further information.
+
+# nixpkgs-merge-bot
+To streamline autoupdates, leverage the nixpkgs-merge-bot by simply commenting `@NixOS/nixpkgs-merge-bot merge` if the package resides in pkgs-by-name and the commenter is among the package maintainers. The bot ensures that all ofborg checks, except for darwin, are successfully completed before merging the pull request. Should the checks still be underway, the bot patiently waits for ofborg to finish before attempting the merge again.
