From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Sat, 15 Mar 2025 13:32:51 +0000
Message-ID: <389363.rc1996862636@nixpkgs.nixlore.dev>
In-Reply-To: <389363.patch.b457b3934067@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev> <389363.patch.b457b3934067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#discussion_r1996862636
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
> @@ -0,0 +1,286 @@
> +{
> +  lib,
> +  stdenv,
> +
> +  replaceVars,
> +  runCommand,
> +  writeShellScriptBin,

```suggestion
  writeShellScriptBin,
  makeDesktopItem,
```
