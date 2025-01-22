From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dafny: 4.8.0 -> 4.9.1
Date: Wed, 22 Jan 2025 13:28:17 +0000
Message-ID: <375809.rc1925323114@nixpkgs.nixlore.dev>
In-Reply-To: <375809.patch.9db602176645@nixpkgs.nixlore.dev>
References: <375809@nixpkgs.nixlore.dev> <375809.patch.9db602176645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375809#discussion_r1925323114
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dafny/package.nix b/pkgs/by-name/da/dafny/package.nix
> @@ -38,19 +38,18 @@ let
> [...]
>    pname = "Dafny";
> -  version = "4.8.0";
> +  version = "4.9.1";
>  
>    src = fetchFromGitHub {
>      owner = "dafny-lang";
>      repo = "dafny";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
