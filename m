From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.firebase-admin: init at 6.6.0
Date: Wed, 29 Jan 2025 01:38:12 +0000
Message-ID: <375130.rc1933097105@nixpkgs.nixlore.dev>
In-Reply-To: <375130.patch.8cae4b0d6959@nixpkgs.nixlore.dev>
References: <375130@nixpkgs.nixlore.dev> <375130.patch.8cae4b0d6959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375130#discussion_r1933097105
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/firebase-admin/default.nix b/pkgs/development/python-modules/firebase-admin/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +buildPythonPackage rec {
> +
> +  pname = "firebase-admin";
> +  version = "6.6.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```

3.7 support is deprecated
