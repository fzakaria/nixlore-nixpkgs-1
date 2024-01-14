From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/parsedmarc: Fix build and runtime
Date: Sun, 14 Jan 2024 16:06:14 +0000
Message-ID: <280940.rc1451759652@nixpkgs.nixlore.dev>
In-Reply-To: <280940@nixpkgs.nixlore.dev>
References: <280940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280940#discussion_r1451759652
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elasticsearch/default.nix b/pkgs/development/python-modules/elasticsearch/default.nix
> @@ -21,13 +21,10 @@ buildPythonPackage rec {
> [...]
>  
> -  nativeBuildInputs = [
> -    elastic-transport
> -  ];
> -
>    propagatedBuildInputs = [
>      urllib3
>      certifi

```suggestion
```

https://github.com/elastic/elasticsearch-py/blob/v8.9.0/setup.py#L54
