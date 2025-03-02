From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.siphash24: init at 1.7
Date: Sun, 02 Mar 2025 18:53:24 +0000
Message-ID: <386440.rc1976692153@nixpkgs.nixlore.dev>
In-Reply-To: <386440@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440#discussion_r1976692153
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcstdaux/package.nix b/pkgs/by-name/li/libcstdaux/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  pkgs,
> +  pkg-config,

```suggestion
  meson,
```
