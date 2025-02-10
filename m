From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-icon-theme: 2024-09-07 -> 2025-02-10
Date: Mon, 10 Feb 2025 20:33:20 +0000
Message-ID: <380982.rc1949841172@nixpkgs.nixlore.dev>
In-Reply-To: <380982.patch.b8613fec1e8a@nixpkgs.nixlore.dev>
References: <380982@nixpkgs.nixlore.dev> <380982.patch.b8613fec1e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380982#discussion_r1949841172
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whitesur-icon-theme/package.nix b/pkgs/by-name/wh/whitesur-icon-theme/package.nix
> @@ -32,13 +32,13 @@ lib.checkListOfEnum "${pname}: theme variants"
>    stdenvNoCC.mkDerivation
>    rec {
>      inherit pname;
> -    version = "2024-09-07";
> +    version = "v2025-02-10";

```suggestion
    version = "2025-02-10";
```

https://github.com/NixOS/nixpkgs/blob/38e15cc875f4f7292d1732f77d7f882073a34865/pkgs/README.md?plain=1#L383-L385
