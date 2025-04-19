From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] coredns: 1.11.3 -> 1.12.1
Date: Sat, 19 Apr 2025 21:39:11 +0000
Message-ID: <400104.rc2051585512@nixpkgs.nixlore.dev>
In-Reply-To: <400104.patch.d79499bfffe3@nixpkgs.nixlore.dev>
References: <400104@nixpkgs.nixlore.dev> <400104.patch.d79499bfffe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400104#discussion_r2051585512
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
> @@ -33,13 +33,13 @@ let
> [...]
>    pname = "coredns";
> -  version = "1.11.3";
> +  version = "1.12.1";
>  
>    src = fetchFromGitHub {
>      owner = "coredns";
>      repo = "coredns";
>      rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
