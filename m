From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vunit: init at 4.7.0
Date: Thu, 22 Aug 2024 13:56:16 +0000
Message-ID: <336227.rc1727112297@nixpkgs.nixlore.dev>
In-Reply-To: <336227.r2254601102@nixpkgs.nixlore.dev>
References: <336227@nixpkgs.nixlore.dev> <336227.r2254601102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336227#discussion_r1727112297
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vunit/default.nix b/pkgs/development/python-modules/vunit/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "4.7.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ol+5kbq9LqhRlm4NvcX02PZJqz5lDjASmDsp/V0Y8i0=";

```suggestion
    hash = "sha256-ol+5kbq9LqhRlm4NvcX02PZJqz5lDjASmDsp/V0Y8i0=";
```
