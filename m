From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: unstable-2022-11-28 -> unstable-2024-06-28
Date: Fri, 03 Jan 2025 08:54:55 +0000
Message-ID: <363315.rc1901580284@nixpkgs.nixlore.dev>
In-Reply-To: <363315.patch.ddddfdc0591d@nixpkgs.nixlore.dev>
References: <363315@nixpkgs.nixlore.dev> <363315.patch.ddddfdc0591d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363315#discussion_r1901580284
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
> @@ -3,44 +3,35 @@
> [...]
> -  useStdenv = if withLibc || doCheck then stdenv else stdenvNoLibs;
> -in
> -
> -useStdenv.mkDerivation {
> +stdenv.mkDerivation {
>    pname = "ngn-k";
> -  version = "unstable-2022-11-28";
> +  version = "unstable-2024-06-28";

```suggestion
  version = "0-unstable-2024-06-28";
```
