From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass2csv: 1.1.0 -> 1.1.1
Date: Mon, 29 Jan 2024 06:39:31 +0000
Message-ID: <284704.rc1469134403@nixpkgs.nixlore.dev>
In-Reply-To: <284704.patch.450099daddb9@nixpkgs.nixlore.dev>
References: <284704@nixpkgs.nixlore.dev> <284704.patch.450099daddb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284704#discussion_r1469134403
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass2csv/default.nix b/pkgs/tools/security/pass2csv/default.nix
> @@ -7,12 +7,12 @@
> [...]
> -  version = "1.1.0";
> +  version = "1.1.1";
>    format = "pyproject";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-sJX09gyyqCszjypRnJj40BzRl8xW963hSbuGDekxGdA=";
> +    sha256 = "sha256-p7r+zDakKy/N+RbxAfGatvkYCDKRh5T3owoYUrHJ5N0=";

```suggestion
    hash = "sha256-p7r+zDakKy/N+RbxAfGatvkYCDKRh5T3owoYUrHJ5N0=";
```
