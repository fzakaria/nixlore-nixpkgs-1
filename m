From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xml2rfc: 3.24.0 -> 3.25.0
Date: Tue, 31 Dec 2024 23:26:03 +0000
Message-ID: <363296.rc1900291592@nixpkgs.nixlore.dev>
In-Reply-To: <363296.patch.4371757a3926@nixpkgs.nixlore.dev>
References: <363296@nixpkgs.nixlore.dev> <363296.patch.4371757a3926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363296#discussion_r1900291592
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xml2rfc/default.nix b/pkgs/development/python-modules/xml2rfc/default.nix
> @@ -24,16 +24,16 @@
>  
>  buildPythonPackage rec {
>    pname = "xml2rfc";
> -  version = "3.24.0";
> +  version = "3.25.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
