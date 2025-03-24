From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litestar: 2.13.0 -> 2.15.1
Date: Mon, 24 Mar 2025 12:19:40 +0000
Message-ID: <389812.rc2010071164@nixpkgs.nixlore.dev>
In-Reply-To: <389812.patch.c775dca2f700@nixpkgs.nixlore.dev>
References: <389812@nixpkgs.nixlore.dev> <389812.patch.c775dca2f700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389812#discussion_r2010071164
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litestar/default.nix b/pkgs/development/python-modules/litestar/default.nix
> @@ -101,11 +105,15 @@ buildPythonPackage rec {
>      "docs/examples/"
>    ];
>  
> +  disabledTests = [
> +    "test_subprocess_async_client"

```suggestion
    # ???
    "test_subprocess_async_client"
```
Can you please add a comment stating why we are skipping this test?
