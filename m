From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netdata: fix darwin; cleanup; 1.47.0 -> 1.47.1
Date: Fri, 13 Sep 2024 00:03:09 +0000
Message-ID: <341472.rc1757734218@nixpkgs.nixlore.dev>
In-Reply-To: <341472.patch.f8726f98ae2d@nixpkgs.nixlore.dev>
References: <341472@nixpkgs.nixlore.dev> <341472.patch.f8726f98ae2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341472#discussion_r1757734218
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -1,36 +1,67 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "netdata";
>      repo = "netdata";
> -    rev = "v${version}";
> -    hash = if withCloudUi
> -      then "sha256-eMapy4HQaEblDfZt2uVSfBWRlkstX7TxZDBgSv5bW/I="
> +    rev = "v${finalAttrs.version}}";

```suggestion
    rev = "v${finalAttrs.version}";
```
