From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] avrdude: updates and enablement of compile-time features
Date: Sat, 13 Apr 2024 20:57:32 +0000
Message-ID: <303276.rc1564252078@nixpkgs.nixlore.dev>
In-Reply-To: <303276.patch.07b7ca834561@nixpkgs.nixlore.dev>
References: <303276@nixpkgs.nixlore.dev> <303276.patch.07b7ca834561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303276#discussion_r1564252078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -1,16 +1,23 @@
> [...]
>    pname = "avrdude";
>    version = "7.3";
>  
>    src = fetchFromGitHub {
>      owner = "avrdudes";
> -    repo = pname;
> -    rev = "v${version}";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "avrdude";
```
