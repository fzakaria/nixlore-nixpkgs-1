From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohttp-swagger: fix build and modernize
Date: Fri, 02 May 2025 00:48:13 +0000
Message-ID: <403428.rc2070968253@nixpkgs.nixlore.dev>
In-Reply-To: <403428.patch.ba4935b9cb91@nixpkgs.nixlore.dev>
References: <403428@nixpkgs.nixlore.dev> <403428.patch.ba4935b9cb91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403428#discussion_r2070968253
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
> @@ -14,40 +15,33 @@
> [...]
> -  preCheck = ''
> -    # The custom client is obsolete
> -    rm tests/conftest.py
> -  '';
> -
>    pythonImportsCheck = [ "aiohttp_swagger" ];
>  
>    meta = with lib; {

```suggestion
  meta = {
```

nit: it's good to clean this up too.
