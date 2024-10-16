From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] .git-blame-ignore-revs: nlohmann-json global name migration
Date: Wed, 16 Oct 2024 19:45:55 +0000
Message-ID: <349122.patch.b4cea930700c@nixpkgs.nixlore.dev>
In-Reply-To: <349122@nixpkgs.nixlore.dev>
References: <349122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349122/commits/b4cea930700ce5a9d5feb9be16c53a605bd09b7d
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 4714b843f203..466bd6c72165 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -189,3 +189,6 @@ ce21e97a1f20dee15da85c084f9d1148d84f853b
 
 # percona: apply nixfmt
 8d14fa2886fec877690c6d28cfcdba4503dbbcea
+
+# nlohmann-json: global name migration
+766678a86bb2a4924449253d8adbf6442b42e969
