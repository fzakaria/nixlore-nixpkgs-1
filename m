From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] .git-blame-ignore-revs: ignore sorting of python-packages
Date: Thu, 27 Mar 2025 16:01:17 +0000
Message-ID: <393764.patch.adc025c9b43d@nixpkgs.nixlore.dev>
In-Reply-To: <393764@nixpkgs.nixlore.dev>
References: <393764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393764/commits/adc025c9b43d8d560e1c5ebb69c2e3d78b372940
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .git-blame-ignore-revs | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 37484899b627..f7abffbb38bf 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -247,3 +247,4 @@ da9a092c34cef6947d7aee2b134f61df45171631
 
 # python-packages: sort with keep-sorted
 fd14c067813572afc03ddbf7cdedc3eab5a59954
+783add849cbca228a36ffdf407e5d380dc2fe6c4
