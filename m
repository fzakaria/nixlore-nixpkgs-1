From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stac-validator: init at 3.4.0
Date: Thu, 17 Oct 2024 11:15:50 +0000
Message-ID: <349140.rc1804579496@nixpkgs.nixlore.dev>
In-Reply-To: <349140.patch.dd98f9d88f83@nixpkgs.nixlore.dev>
References: <349140@nixpkgs.nixlore.dev> <349140.patch.dd98f9d88f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349140#discussion_r1804579496
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stac-validator/package.nix b/pkgs/by-name/st/stac-validator/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  build-system = [ python3Packages.setuptools ];
> +
> +  propagatedBuildInputs = [
> +    python3Packages.click
> +    python3Packages.jsonschema
> +    python3Packages.requests
> +  ];

```suggestion
  dependencies = with python3Packages; [
    click
    jsonschema
    requests
  ];
```
