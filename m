From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.microsoft-kiota-abstractions: 1.9.3 -> 1.9.5
Date: Tue, 12 Aug 2025 04:17:46 +0000
Message-ID: <420825.rc2268535196@nixpkgs.nixlore.dev>
In-Reply-To: <420825.patch.b0ffd984a843@nixpkgs.nixlore.dev>
References: <420825@nixpkgs.nixlore.dev> <420825.patch.b0ffd984a843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420825#discussion_r2268535196
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix b/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
> @@ -14,16 +14,16 @@
> [...]
>    disabled = pythonOlder "3.9";
>  
>    src = fetchFromGitHub {
>      owner = "microsoft";
>      repo = "kiota-python";
> -    tag = "microsoft-kiota-abstractions-v${version}";
> -    hash = "sha256-FUfVkJbpD0X7U7DPzyoh+84Bk7C07iLT9dmbUeliFu8=";
> +    tag = "microsoft-kiota-serialization-text-v${version}";

```suggestion
    tag = "microsoft-kiota-abstractions-v${version}";
```
