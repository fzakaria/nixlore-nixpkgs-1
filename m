From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.dvclive: 3.41.1 -> 3.42.0
Date: Mon, 19 Feb 2024 14:11:18 +0000
Message-ID: <289556.rc1494606166@nixpkgs.nixlore.dev>
In-Reply-To: <289556.patch.3155577f36f1@nixpkgs.nixlore.dev>
References: <289556@nixpkgs.nixlore.dev> <289556.patch.3155577f36f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289556#discussion_r1494606166
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dvclive/default.nix b/pkgs/development/python-modules/dvclive/default.nix
> @@ -32,7 +32,7 @@
>  
>  buildPythonPackage rec {
>    pname = "dvclive";
> -  version = "3.41.1";
> +  version = "3.42.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
https://github.com/iterative/dvclive/blob/170be6f4ee46b3007a02498c3d9bd76d5da0c73d/pyproject.toml#L23
