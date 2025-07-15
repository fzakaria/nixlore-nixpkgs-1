From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] valkey: 8.0.3 -> 8.0.4
Date: Tue, 15 Jul 2025 10:26:37 +0000
Message-ID: <425373.c3073062211@nixpkgs.nixlore.dev>
In-Reply-To: <425373@nixpkgs.nixlore.dev>
References: <425373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425373#issuecomment-3073062211
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
➜ git fetch upstream staging
➜ git diff backport-423497-to-staging-25.05 staging -- pkgs/by-name/va/valkey/package.nix
diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index e70d313041bb..71f1316ca1d4 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   lua,
   jemalloc,
   pkg-config,
 ```
 
Only difference is the removal of the unused `fetchpatch2` input.
