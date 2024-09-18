From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fedifetcher: add meta.changelog
Date: Wed, 18 Sep 2024 12:33:07 +0000
Message-ID: <342789.patch.77f6d18c9edb@nixpkgs.nixlore.dev>
In-Reply-To: <342789@nixpkgs.nixlore.dev>
References: <342789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342789/commits/77f6d18c9edb6bbd545b1278dca032a28c464967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fedifetcher/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/fedifetcher/default.nix b/pkgs/tools/misc/fedifetcher/default.nix
index f141c713b165..dbdf514dbb90 100644
--- a/pkgs/tools/misc/fedifetcher/default.nix
+++ b/pkgs/tools/misc/fedifetcher/default.nix
@@ -42,6 +42,7 @@ python3.pkgs.buildPythonApplication rec {
       own Mastodon instance.
     '';
     homepage = "https://blog.thms.uk/fedifetcher";
+    changelog = "https://github.com/nanos/FediFetcher/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = teams.c3d2.members;
     mainProgram = "fedifetcher";
