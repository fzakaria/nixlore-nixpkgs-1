From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-package: init at 0.17.2
Date: Wed, 23 Apr 2025 12:37:01 +0000
Message-ID: <399311.rc2055954714@nixpkgs.nixlore.dev>
In-Reply-To: <399311.patch.87349255f5f9@nixpkgs.nixlore.dev>
References: <399311@nixpkgs.nixlore.dev> <399311.patch.87349255f5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399311#discussion_r2055954714
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ament-package/default.nix b/pkgs/development/python-modules/ament-package/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "ament-package";
> +  version = "0.17.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ament";
> +    repo = "ament_package";
> +    rev = "${version}";

```suggestion
    tag = version;
```
