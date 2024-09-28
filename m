From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] act: 0.2.66 -> 0.2.67
Date: Sat, 28 Sep 2024 21:53:13 +0000
Message-ID: <343620.rc1779805447@nixpkgs.nixlore.dev>
In-Reply-To: <343620.patch.9bfcb3b9836d@nixpkgs.nixlore.dev>
References: <343620@nixpkgs.nixlore.dev> <343620.patch.9bfcb3b9836d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343620#discussion_r1779805447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
> @@ -1,20 +1,24 @@
> [...]
> -buildGoModule rec {
> +let
>    pname = "act";
> -  version = "0.2.66";
> +  version = "0.2.67";
> +in
> +buildGoModule {
> +  inherit pname version;

```suggestion
  pname = "act";
  inherit version;
```
