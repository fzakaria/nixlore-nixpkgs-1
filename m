From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: only generate shell completions when possible
Date: Mon, 25 Nov 2024 23:11:27 +0000
Message-ID: <358982.rc1857458388@nixpkgs.nixlore.dev>
In-Reply-To: <358982.patch.8901aab5ed63@nixpkgs.nixlore.dev>
References: <358982@nixpkgs.nixlore.dev> <358982.patch.8901aab5ed63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358982#discussion_r1857458388
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -1,4 +1,5 @@
>  {
> +  stdenv,
>    lib,

```suggestion
  lib,
  stdenv,
```
