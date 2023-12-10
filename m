From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] upx: 4.2.0 -> 4.2.1, add update script, version test, finalAttrs
Date: Sun, 10 Dec 2023 16:51:10 +0000
Message-ID: <273209.rc1421782584@nixpkgs.nixlore.dev>
In-Reply-To: <273209.patch.3ca45e2bbb1d@nixpkgs.nixlore.dev>
References: <273209@nixpkgs.nixlore.dev> <273209.patch.3ca45e2bbb1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273209#discussion_r1421782584
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/upx/default.nix b/pkgs/tools/compression/upx/default.nix
> @@ -1,23 +1,34 @@
> [...]
>    pname = "upx";
> -  version = "4.2.0";
> +  version = "4.2.1";
>    src = fetchFromGitHub {
>      owner = "upx";
> -    repo = pname;
> -    rev = "v${version}";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "upx";
```

in case someone want to override pname.
