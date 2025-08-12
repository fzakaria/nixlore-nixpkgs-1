From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-serialization-json: 1.9.3 -> 1.9.5
Date: Tue, 12 Aug 2025 04:17:00 +0000
Message-ID: <421747.rc2268534533@nixpkgs.nixlore.dev>
In-Reply-To: <421747.patch.21e4f5cda365@nixpkgs.nixlore.dev>
References: <421747@nixpkgs.nixlore.dev> <421747.patch.21e4f5cda365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421747#discussion_r2268534533
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix b/pkgs/development/python-modules/microsoft-kiota-serialization-json/default.nix
> @@ -13,16 +13,16 @@
> [...]
>    disabled = pythonOlder "3.9";
>  
>    src = fetchFromGitHub {
>      owner = "microsoft";
>      repo = "kiota-python";
> -    tag = "microsoft-kiota-serialization-json-v${version}";
> -    hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
> +    tag = "microsoft-kiota-serialization-text-v${version}";

```suggestion
    tag = "microsoft-kiota-serialization-json-v${version}";
```
