From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{pycvc,pypicohsm}: init
Date: Thu, 31 Oct 2024 14:09:55 +0000
Message-ID: <340589.rc1824544774@nixpkgs.nixlore.dev>
In-Reply-To: <340589.patch.baef9b3e7606@nixpkgs.nixlore.dev>
References: <340589@nixpkgs.nixlore.dev> <340589.patch.baef9b3e7606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340589#discussion_r1824544774
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycvc/default.nix b/pkgs/development/python-modules/pycvc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-ePm9EP+VgnB7EGe6DalmxOH+r3AY4gaihzYAJEnOyvI=";
> +  };
> +
> +  propagatedBuildInputs = (with python3.pkgs; [ cryptography ]);

```suggestion
  propagatedBuildInputs = [ cryptography ];
```
