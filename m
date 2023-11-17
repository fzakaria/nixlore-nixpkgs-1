From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.aioresponses: 0.7.4 -> 0.7.5
Date: Fri, 17 Nov 2023 03:18:27 +0000
Message-ID: <267838.rc1396643933@nixpkgs.nixlore.dev>
In-Reply-To: <267838.patch.a4f5a8dc459b@nixpkgs.nixlore.dev>
References: <267838@nixpkgs.nixlore.dev> <267838.patch.a4f5a8dc459b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267838#discussion_r1396643933
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
> @@ -45,10 +45,10 @@ buildPythonPackage rec {
> [...]
> -  meta = {
> +  meta = with lib; {
>      description = "A helper to mock/fake web requests in python aiohttp package";
>      homepage = "https://github.com/pnuckowski/aioresponses";
> -    license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ rvl ];
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rvl ];

```suggestion
    maintainers = with maintainers; [ rvl fab ];
```
