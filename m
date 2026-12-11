From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: 1.19.0 -> 1.20.0
Date: Fri, 11 Dec 2026 17:42:13 +0000
Message-ID: <597930.rc4891520322@nixpkgs.nixlore.dev>
In-Reply-To: <597930.patch.1d9ac040f486@nixpkgs.nixlore.dev>
References: <597930@nixpkgs.nixlore.dev> <597930.patch.1d9ac040f486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597930#discussion_r4891520322
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -21,16 +21,16 @@
> [...]
>    pname = "rbw";
> -  version = "1.19.0";
> +  version = "1.20.0";
>  
>    src = fetchFromGitHub {
>      owner = "TimotheFCN";
>      repo = "rbw-ng";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
