From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yafc-ce: 2.8.0 -> 2.9.0
Date: Tue, 04 Mar 2025 18:02:38 +0000
Message-ID: <386985.c2698486136@nixpkgs.nixlore.dev>
In-Reply-To: <386985@nixpkgs.nixlore.dev>
References: <386985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386985#issuecomment-2698486136
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what the procedures are to actually *edit* the PR, but the following diff can be applied due to changed dependencies (not quite sure what version caused it):
```diff
diff --git i/pkgs/by-name/ya/yafc-ce/deps.json w/pkgs/by-name/ya/yafc-ce/deps.json
index fa4b0d10fd9a..e3e3d046b6da 100644
--- i/pkgs/by-name/ya/yafc-ce/deps.json
+++ w/pkgs/by-name/ya/yafc-ce/deps.json
@@ -34,16 +34,6 @@
     "version": "3.26.1",
     "hash": "sha256-1tHxDuJwwvJWZ3H9ooPFAKuaJIthSdTDlmjHlxH/euc="
   },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.osx-arm64",
-    "version": "8.0.10",
-    "hash": "sha256-GL7OjLalZPKLsoheVJAmVStJFpJ7zTDJtikCP7fB3jU="
-  },
-  {
-    "pname": "Microsoft.AspNetCore.App.Runtime.osx-x64",
-    "version": "8.0.10",
-    "hash": "sha256-u6/4q54irXtyKSSi1bH6HYrvcod7yfs5YdYD0NXeYbs="
-  },
   {
     "pname": "Microsoft.CodeCoverage",
     "version": "17.11.1",
@@ -54,26 +44,6 @@
     "version": "17.11.1",
     "hash": "sha256-0JUEucQ2lzaPgkrjm/NFLBTbqU1dfhvhN3Tl3moE6mI="
   },
-  {
-    "pname": "Microsoft.NETCore.App.Host.osx-arm64",
-    "version": "8.0.10",
-    "hash": "sha256-IZ59kjeU/mGHBVXtOO5AFK0ocxwFAkFqwtn99N+l0zw="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Host.osx-x64",
-    "version": "8.0.10",
-    "hash": "sha256-B4aqUvMpyewAwquTRVh+bs2RG875ZsveYQU89+4VFxw="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.osx-arm64",
-    "version": "8.0.10",
-    "hash": "sha256-0fH2KlzVL5ydblrVtBtAoHa5kNYY92Wzv8FCVqav3Mw="
-  },
-  {
-    "pname": "Microsoft.NETCore.App.Runtime.osx-x64",
-    "version": "8.0.10",
-    "hash": "sha256-XKUQ0DDWWbZNtgGPKhdI7ufpd9Ki1EcOcK9ojiaWEVM="
-  },
   {
     "pname": "Microsoft.TestPlatform.ObjectModel",
     "version": "17.11.1",

```
