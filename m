From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] creality-print: init at 4.3.7
Date: Thu, 09 May 2024 23:29:33 +0000
Message-ID: <308854.rc1596093799@nixpkgs.nixlore.dev>
In-Reply-To: <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
References: <308854@nixpkgs.nixlore.dev> <308854.patch.61775cb455f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308854#discussion_r1596093799
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/creality-print/package.nix b/pkgs/by-name/cr/creality-print/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  appimageTools,
> +}:
> +let
> +  pname = "creality-print";
> +
> +  version = if stdenv.isLinux then "4.3.7.6627" else "4.3.8.6984";
> +
> +  versionChangelog = lib.concatStringsSep "." (lib.take 3 (lib.splitString "." version));

```suggestion
  pname = "creality-print";
  version = if stdenv.isLinux then "4.3.7.6627" else "4.3.8.6984";
  versionChangelog = lib.concatStringsSep "." (lib.take 3 (lib.splitString "." version));
```
