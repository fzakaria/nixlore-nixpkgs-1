From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pymiele: init at 0.1.7
Date: Tue, 05 Dec 2023 19:58:35 +0000
Message-ID: <272316.rc1416211464@nixpkgs.nixlore.dev>
In-Reply-To: <272316.patch.b61b6139746d@nixpkgs.nixlore.dev>
References: <272316@nixpkgs.nixlore.dev> <272316.patch.b61b6139746d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272316#discussion_r1416211464
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymiele/default.nix b/pkgs/development/python-modules/pymiele/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.1.7";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchPypi {
> +    pname = "pymiele";
> +    inherit version;

```suggestion
    inherit pname version;
```
