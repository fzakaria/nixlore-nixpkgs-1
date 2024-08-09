From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtk_uartboot: init at 0.1.1
Date: Fri, 09 Aug 2024 18:21:05 +0000
Message-ID: <333260.c2278499857@nixpkgs.nixlore.dev>
In-Reply-To: <333260@nixpkgs.nixlore.dev>
References: <333260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333260#issuecomment-2278499857
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, I hate it.

```diff
diff --git a/pkgs/by-name/mt/mtk_uartboot/package.nix b/pkgs/by-name/mt/mtk_uartboot/package.nix
index a9c0233c9556..34549bb688fa 100644
--- a/pkgs/by-name/mt/mtk_uartboot/package.nix
+++ b/pkgs/by-name/mt/mtk_uartboot/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, darwin
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
 }:
```

Now I can't use visual mode in vim to modify or remove multiple lines of `,`.

I dislike this change, oh well.
