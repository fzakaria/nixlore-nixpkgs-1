From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyndnsc: 0.6.1 -> 0.6.1-unstable
Date: Sun, 10 Nov 2024 00:49:31 +0000
Message-ID: <353722.rc1835555004@nixpkgs.nixlore.dev>
In-Reply-To: <353722@nixpkgs.nixlore.dev>
References: <353722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353722#discussion_r1835555004
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dyndns/dyndnsc/default.nix b/pkgs/applications/networking/dyndns/dyndnsc/default.nix
> @@ -1,62 +1,50 @@
> [...]
> -  fetchPypi,
> +  fetchFromGitHub,
>  }:
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "dyndnsc";
> -  version = "0.6.1";
> +  version = "develop-2024-11-04";

```suggestion
  version = "0.6.1-unstable-2024-11-04";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
