From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.socid-extractor: 0.0.26 -> 0.0.27
Date: Sun, 15 Dec 2024 04:08:07 +0000
Message-ID: <365289.rc1885481437@nixpkgs.nixlore.dev>
In-Reply-To: <365289.patch.007af7841416@nixpkgs.nixlore.dev>
References: <365289@nixpkgs.nixlore.dev> <365289.patch.007af7841416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365289#discussion_r1885481437
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/socid-extractor/default.nix b/pkgs/development/python-modules/socid-extractor/default.nix
> @@ -10,16 +10,16 @@
> [...]
>      repo = pname;
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-3ht/wlxB40k4n0DTBGAvAl7yPiUIZqAe+ECbtkyMTzk=";
> +    tag = "v${version}";
> +    hash = "sha256-oiXIxNvedEk+EufYzxhvRr8m+kuQRs0J62Yel5JLenQ=";
>    };
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
