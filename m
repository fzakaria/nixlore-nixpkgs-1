From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glider: init at 0.16.3
Date: Thu, 14 Mar 2024 23:59:21 +0000
Message-ID: <295219.rc1525612592@nixpkgs.nixlore.dev>
In-Reply-To: <295219.patch.e0a91b293b73@nixpkgs.nixlore.dev>
References: <295219@nixpkgs.nixlore.dev> <295219.patch.e0a91b293b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295219#discussion_r1525612592
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glider/package.nix b/pkgs/by-name/gl/glider/package.nix
> @@ -0,0 +1,36 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +buildGoModule rec{

```suggestion
buildGoModule rec {
```

i've never seen a package that didn't put a space after `rec`, probably best to keep formatting in line with the rest of nixpkgs.
