From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-serialization-form: 1.9.3 -> 1.9.5
Date: Tue, 12 Aug 2025 21:16:01 +0000
Message-ID: <420913.rc2271270829@nixpkgs.nixlore.dev>
In-Reply-To: <420913.patch.79f81a97935d@nixpkgs.nixlore.dev>
References: <420913@nixpkgs.nixlore.dev> <420913.patch.79f81a97935d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420913#discussion_r2271270829
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-form/default.nix
> @@ -13,16 +13,16 @@
> [...]
>    disabled = pythonOlder "3.9";
>  
>    src = fetchFromGitHub {
>      owner = "microsoft";
>      repo = "kiota-python";
> -    tag = "microsoft-kiota-serialization-form-v${version}";
> -    hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
> +    tag = "microsoft-kiota-serialization-text-v${version}";

```suggestion
    tag = "microsoft-kiota-serialization-form-v${version}";
```
