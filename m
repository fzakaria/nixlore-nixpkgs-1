From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl8852au: unstable-2024-04-16 -> unstable-2024-05-06
Date: Fri, 19 Jul 2024 15:46:52 +0000
Message-ID: <325905.rc1684566757@nixpkgs.nixlore.dev>
In-Reply-To: <325905.patch.ccac719bfb6b@nixpkgs.nixlore.dev>
References: <325905@nixpkgs.nixlore.dev> <325905.patch.ccac719bfb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325905#discussion_r1684566757
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852au/default.nix b/pkgs/os-specific/linux/rtl8852au/default.nix
> @@ -1,14 +1,14 @@
> [...]
> +  version = "${kernel.version}-unstable-2024-05-06";
>  
>    src = fetchFromGitHub {
>      owner = "lwfinger";
> -    repo = "rtl8852au";
> -    rev = "5894bc6fed2bcaa525d13fcee1edada8aba67f2b";
> -    hash = "sha256-R4Yb/jbh3nMgM41ByFjtkCMbsh/mmMRJ7CcvCRUvKu8=";
> +    repo = pname;

```suggestion
    repo = "rtl8852au";
```

please undo this, this is considered an anti pattern
