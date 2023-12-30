From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delve: 1.21.2 -> 1.22.0
Date: Sat, 30 Dec 2023 13:11:04 +0000
Message-ID: <277658.rc1438595049@nixpkgs.nixlore.dev>
In-Reply-To: <277658.patch.75524fd826be@nixpkgs.nixlore.dev>
References: <277658@nixpkgs.nixlore.dev> <277658.patch.75524fd826be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277658#discussion_r1438595049
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "1.22.0";
>  
>    src = fetchFromGitHub {
>      owner = "go-delve";
>      repo = "delve";
>      rev = "v${version}";
> -    sha256 = "sha256-DgRqdO7ztQ57B6N9ABcI2D/SQkUVh/IUib8/xk3EeRA=";
> +    sha256 = "sha256-uYUl8PMBRf73wwo+oOYda0sTfD1gnDThtNc3sg8Q328=";

```suggestion
    hash = "sha256-uYUl8PMBRf73wwo+oOYda0sTfD1gnDThtNc3sg8Q328=";
```
