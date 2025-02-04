From: "maxhbr" <maxhbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python anytree
Date: Tue, 04 Feb 2025 09:44:49 +0000
Message-ID: <375763.c2633379002@nixpkgs.nixlore.dev>
In-Reply-To: <375763@nixpkgs.nixlore.dev>
References: <375763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375763#issuecomment-2633379002
X-GitHub-Login: maxhbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me the patch above did not work and I used instead:
```diff
diff --git a/pyproject.toml b/pyproject.toml
index d329ac9..a8a24bd 100644
--- a/pyproject.toml
+++ b/pyproject.toml
@@ -1,3 +1,7 @@
+[project]
+name = "anytree"
+version = "2.12.1"
+
 [tool.poetry]
 name = "anytree"
 version = "2.12.1"
```
