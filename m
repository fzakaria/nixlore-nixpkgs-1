From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sheep_net: init
Date: Tue, 15 Jul 2025 18:02:17 +0000
Message-ID: <423744.rc2208247954@nixpkgs.nixlore.dev>
In-Reply-To: <423744.rc2208013514@nixpkgs.nixlore.dev>
References: <423744@nixpkgs.nixlore.dev> <423744.rc2208013514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423744#discussion_r2208247954
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sheep-net/module_init.patch b/pkgs/os-specific/linux/sheep-net/module_init.patch

```
From 102a20f80f94d068bfd9ff5205eca0ba8fdd40f2 Mon Sep 17 00:00:00 2001
From: matthewcroughan <matt@croughan.sh>
Date: Fri, 23 May 2025 15:31:27 +0100
Subject: [PATCH] use module_init

---
 0001-use-module_init.patch                    | 34 +++++++++++++++++++
 .../src/Unix/Linux/NetDriver/sheep_net.c      | 12 +++----
 2 files changed, 40 insertions(+), 6 deletions(-)
 create mode 100644 0001-use-module_init.patch

diff --git a/0001-use-module_init.patch b/0001-use-module_init.patch
new file mode 100644
index 00000000..b5190eb0
--- /dev/null
+++ b/0001-use-module_init.patch
@@ -0,0 +1,34 @@
+From 0a8f823ccc33b11fcf1812a7cdfba8b65c81a007 Mon Sep 17 00:00:00 2001
+From: matthewcroughan <matt@croughan.sh>
+Date: Fri, 23 May 2025 15:31:27 +0100
+Subject: [PATCH] use module_init
```
is this a valid patch? It seems that the header is there twice.
