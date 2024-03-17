From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vesktop: 1.5.0 -> 1.5.1
Date: Sun, 17 Mar 2024 03:19:31 +0000
Message-ID: <296306.rc1527403572@nixpkgs.nixlore.dev>
In-Reply-To: <296306.patch.9552ed829865@nixpkgs.nixlore.dev>
References: <296306@nixpkgs.nixlore.dev> <296306.patch.9552ed829865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296306#discussion_r1527403572
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
>        dontBuild = true;
>        dontFixup = true;
>        outputHashMode = "recursive";
> -      outputHash = "sha256-cnk+KFdvsgG1wGDib7zgIS6/RkrR5EYAHtHcrFSU0Es=";
> +      outputHash = "sha256-y7lOkFNcsJlRCiTdTb5AW4a5WXov2+bYyHjuXJHAubQ=";

```suggestion
      outputHash = "sha256-JLjJZYFMH4YoIFuyXbGUp6lIy+VlYZtmwk2+oUwtTxQ=";
```
