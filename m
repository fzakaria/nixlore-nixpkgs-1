From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tail-tray: 0.2.13 -> 0.2.14
Date: Thu, 20 Feb 2025 12:05:39 +0000
Message-ID: <383576.r2629649963@nixpkgs.nixlore.dev>
In-Reply-To: <383576@nixpkgs.nixlore.dev>
References: <383576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383576#pullrequestreview-2629649963
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Needs a patch.

```diff
-  patches = [ ./desktop.patch ];
+  patches = [
+    ./desktop.patch
+    (fetchpatch {
+      url = "https://github.com/SneWs/tail-tray/commit/3b8f4f237c8dbecdbcc53f2e77b1ccf93d3e7a3a.patch";
+      hash = "sha256-vpp+AEd1wzZLgBTdfN80z3diz5WbHYO4IzWaL2BTyuo=";
+    })
+  ];
```
