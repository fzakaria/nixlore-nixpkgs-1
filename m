From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit: `2.2.0` -> `3.0.2`
Date: Sun, 10 Nov 2024 22:15:24 +0000
Message-ID: <354955.rc1835795725@nixpkgs.nixlore.dev>
In-Reply-To: <354955.patch.4841b84ef369@nixpkgs.nixlore.dev>
References: <354955@nixpkgs.nixlore.dev> <354955.patch.4841b84ef369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354955#discussion_r1835795725
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
> @@ -5,53 +5,62 @@
> [...]
> +  username = "dooit-org";
> +  repo = "dooit";
> +  ver = "3.0.2";
>  in
>  python3.pkgs.buildPythonApplication rec {
>    pname = "dooit";
> -  version = "2.2.0";
> +  version = ver;

```suggestion
  version = "3.0.2";
```
