From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-japanese: init at 0-unstable-2023-08-02
Date: Thu, 14 Mar 2024 23:42:16 +0000
Message-ID: <295849.rc1525604074@nixpkgs.nixlore.dev>
In-Reply-To: <295849.patch.40a4559adbfe@nixpkgs.nixlore.dev>
References: <295849@nixpkgs.nixlore.dev> <295849.patch.40a4559adbfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295849#discussion_r1525604074
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-japanese/package.nix b/pkgs/by-name/ri/rime-japanese/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "rime-japanese";
> +  version = "unstable-20230802";

```suggestion
  version = "0-unstable-2023-08-02";
```

this is the recommended version format for packages that don't have tags.
