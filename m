From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: build from source
Date: Thu, 04 Jun 2026 08:27:20 +0000
Message-ID: <353182.rc3354574986@nixpkgs.nixlore.dev>
In-Reply-To: <353182.patch.dc38d0a8f890@nixpkgs.nixlore.dev>
References: <353182@nixpkgs.nixlore.dev> <353182.patch.dc38d0a8f890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353182#discussion_r3354574986
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
> @@ -1,38 +1,36 @@
> [...]
> +  stdenv,
>    versionCheckHook,
> -  writeShellScript,
>    xxd,
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "yabai";
>    version = "7.1.25";

```suggestion
  version = "7.1.25";
  
  __structuredAttrs = true;
  strictDeps = true;
```
