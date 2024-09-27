From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Fri, 27 Sep 2024 04:09:01 +0000
Message-ID: <342749.rc1777982114@nixpkgs.nixlore.dev>
In-Reply-To: <342749.patch.4bb19284a54f@nixpkgs.nixlore.dev>
References: <342749@nixpkgs.nixlore.dev> <342749.patch.4bb19284a54f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342749#discussion_r1777982114
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
> @@ -2,33 +2,44 @@
> [...]
> -    hash = "sha256-Ps/vzJv0W1+wy1mSJaqRNNU6CoCMchReHIocB9kPrGs=";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-657l7M7euUGXXKTrQyB/kVA4miyePr310enhkaSBJss=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
