From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.eth-account: 0.9.0 -> 0.13.3
Date: Thu, 12 Sep 2024 01:35:49 +0000
Message-ID: <341210.rc1755960604@nixpkgs.nixlore.dev>
In-Reply-To: <341210.patch.365ab88793c8@nixpkgs.nixlore.dev>
References: <341210@nixpkgs.nixlore.dev> <341210.patch.365ab88793c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341210#discussion_r1755960604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-account/default.nix b/pkgs/development/python-modules/eth-account/default.nix
> @@ -16,15 +16,15 @@
> [...]
>      owner = "ethereum";
>      repo = "eth-account";
>      rev = "v${version}";
> -    hash = "sha256-Ps/vzJv0W1+wy1mSJaqRNNU6CoCMchReHIocB9kPrGs=";
> +    hash = "sha256-657l7M7euUGXXKTrQyB/kVA4miyePr310enhkaSBJss=";
>    };
>  
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
