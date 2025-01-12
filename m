From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxpy: 1.6.3 -> 1.6.4
Date: Sun, 12 Jan 2025 04:36:07 +0000
Message-ID: <373098.rc1912365724@nixpkgs.nixlore.dev>
In-Reply-To: <373098.patch.d682baadd396@nixpkgs.nixlore.dev>
References: <373098@nixpkgs.nixlore.dev> <373098.patch.d682baadd396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373098#discussion_r1912365724
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zx/zxpy/package.nix b/pkgs/by-name/zx/zxpy/package.nix
> @@ -2,32 +2,23 @@
> [...]
> +let
> +  version = "1.6.4";
> +in
> +python3.pkgs.buildPythonApplication {
>    pname = "zxpy";
> -  version = "1.6.3";
> +  inherit version;
>    format = "pyproject";

```suggestion
  pyproject = true;
```
