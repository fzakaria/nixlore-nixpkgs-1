From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mvt: init at 2.5.4
Date: Tue, 29 Oct 2024 07:39:13 +0000
Message-ID: <350078.rc1820274259@nixpkgs.nixlore.dev>
In-Reply-To: <350078@nixpkgs.nixlore.dev>
References: <350078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350078#discussion_r1820274259
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/NSKeyedUnArchiver/default.nix b/pkgs/development/python-modules/NSKeyedUnArchiver/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "NSKeyedUnArchiver";
> +  version = "1.2";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.8";

```suggestion
```

No more python 3.8 in tree
