From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttyplot: 1.5.2 -> 1.6.1
Date: Fri, 12 Jan 2024 22:30:41 +0000
Message-ID: <280602.rc1450983139@nixpkgs.nixlore.dev>
In-Reply-To: <280602.patch.48ec5af9947e@nixpkgs.nixlore.dev>
References: <280602@nixpkgs.nixlore.dev> <280602.patch.48ec5af9947e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280602#discussion_r1450983139
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ttyplot/default.nix b/pkgs/tools/misc/ttyplot/default.nix
> @@ -1,21 +1,20 @@
> [...]
> +  version = "1.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "tenox7";
>      repo = "ttyplot";
>      rev = version;
> -    sha256 = "sha256-BYMdGNDl8HUin1Hu4Fqgx305a/tTt1fztqlT2vDeTh8=";
> +    sha256 = "sha256-SQ5keCcwzQsSxfSevQwRa1eNf+8JXsrh1vljehI4tPc=";

```suggestion
    hash = "sha256-SQ5keCcwzQsSxfSevQwRa1eNf+8JXsrh1vljehI4tPc=";
```
