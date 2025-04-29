From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-jsonschema: 0.30.0 -> 0.33.0
Date: Tue, 29 Apr 2025 22:07:38 +0000
Message-ID: <399768.rc2067496925@nixpkgs.nixlore.dev>
In-Reply-To: <399768.patch.83087e2f1d09@nixpkgs.nixlore.dev>
References: <399768@nixpkgs.nixlore.dev> <399768.patch.83087e2f1d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399768#discussion_r2067496925
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/check-jsonschema/package.nix b/pkgs/by-name/ch/check-jsonschema/package.nix
> @@ -1,54 +1,53 @@
> [...]
>    pname = "check-jsonschema";
> -  version = "0.30.0";
> -  format = "setuptools";
> +  version = "0.33.0";
> +  pyproject = true;
>  
> -  disabled = pythonOlder "3.7";
> +  disabled = python3Packages.pythonOlder "3.7";

```suggestion
```

3.10 is the oldest supported Python here, so you can remove this line.
