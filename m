From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] git-blame-ignore-revs: Add BSD reformatting
Date: Mon, 06 May 2024 14:55:42 +0000
Message-ID: <309577.patch.49bf0587cca5@nixpkgs.nixlore.dev>
In-Reply-To: <309577@nixpkgs.nixlore.dev>
References: <309577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309577/commits/49bf0587cca566876431f5f44fa87955247aa3d3
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 432191b92de4..c6e1c1da6942 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -108,3 +108,6 @@ fb0e5be84331188a69b3edd31679ca6576edb75a
 
 # postgresql: move packages.nix to ext/default.nix
 719034f6f6749d624faa28dff259309fc0e3e730
+
+# pkgs/os-specific/bsd: Reformat with nixfmt-rfc-style 2024-03-01
+3fe3b055adfc020e6a923c466b6bcd978a13069a
