From: "Jakob Beckmann" <f4z3r-github@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: remove link to git repo on luatext luarock
Date: Sat, 04 May 2024 12:36:56 +0000
Message-ID: <309030.patch.88369ef55bd6@nixpkgs.nixlore.dev>
In-Reply-To: <309030@nixpkgs.nixlore.dev>
References: <309030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309030/commits/88369ef55bd6cd77a6aaf68a2ed3071bac272257
X-GitHub-Login: f4z3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/luarocks-packages.csv | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index b3d958ef7d36..0091e93b7d58 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -85,7 +85,7 @@ luasocket,,,,,,
 luasql-sqlite3,,,,,,vyp
 luassert,,,,,,
 luasystem,,,,,,
-luatext,https://github.com/f4z3r/luatext,,,,,
+luatext,,,,,,
 luaunbound,,,,,,
 luaunit,,,,,,lockejan
 luautf8,,,,,,pstn
