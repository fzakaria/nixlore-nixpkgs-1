From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pb: 0.5.2 -> 0.6.0
Date: Fri, 07 Feb 2025 17:05:23 +0000
Message-ID: <378430.rc1946873613@nixpkgs.nixlore.dev>
In-Reply-To: <378430.patch.f4684aef5730@nixpkgs.nixlore.dev>
References: <378430@nixpkgs.nixlore.dev> <378430.patch.f4684aef5730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378430#discussion_r1946873613
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pb/package.nix b/pkgs/by-name/pb/pb/package.nix
> @@ -2,22 +2,20 @@
> [...]
>    pname = "pb";
> -  version = "0.5.2";
> +  version = "0.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "parseablehq";
>      repo = pname;
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
