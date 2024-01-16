From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.refery: init at 2.1.0 and maintainers: add rostan-t
Date: Tue, 16 Jan 2024 04:22:37 +0000
Message-ID: <280798.rc1452912367@nixpkgs.nixlore.dev>
In-Reply-To: <280798.patch.d04bb2d74f72@nixpkgs.nixlore.dev>
References: <280798@nixpkgs.nixlore.dev> <280798.patch.d04bb2d74f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280798#discussion_r1452912367
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refery/default.nix b/pkgs/development/python-modules/refery/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "refery";
> +  version = "2.1.0";
> +  format = "pyproject";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "daafdc841e2293db12dcf11bcc38605fbc347a774ee3af1cb23e60cd3a75f6a2";

```suggestion
    hash = "daafdc841e2293db12dcf11bcc38605fbc347a774ee3af1cb23e60cd3a75f6a2";
```
it's preferred to use hash over sha256 if the fetcher supports it
