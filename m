From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/scripts/kde/generate-sources: update URL format
Date: Thu, 12 Sep 2024 15:58:25 +0000
Message-ID: <341409.patch.b9b940b8b9d0@nixpkgs.nixlore.dev>
In-Reply-To: <341409@nixpkgs.nixlore.dev>
References: <341409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341409/commits/b9b940b8b9d0f9f9479726c4b9df3961aa217ff8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/kde/generate-sources.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/scripts/kde/generate-sources.py b/maintainers/scripts/kde/generate-sources.py
index 4f43710997f4..a5a5fbfd7223 100755
--- a/maintainers/scripts/kde/generate-sources.py
+++ b/maintainers/scripts/kde/generate-sources.py
@@ -75,7 +75,7 @@ def main(set: str, version: str, nixpkgs: pathlib.Path, sources_url: Optional[st
             "gear": "releases",
             "plasma": "plasma",
         }[set]
-        sources_url = f"https://kde.org/info/sources/source-{set_url}-{version}.html"
+        sources_url = f"https://kde.org/info/sources/source-{set_url}-{version}/"
 
     sources = httpx.get(sources_url)
     sources.raise_for_status()
