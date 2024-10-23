From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addwater: init at 1.1.6
Date: Wed, 23 Oct 2024 08:33:28 +0000
Message-ID: <350254.rc1812188992@nixpkgs.nixlore.dev>
In-Reply-To: <350254.patch.a78684df8483@nixpkgs.nixlore.dev>
References: <350254@nixpkgs.nixlore.dev> <350254.patch.a78684df8483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350254#discussion_r1812188992
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/addwater/package.nix b/pkgs/by-name/ad/addwater/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  appstream,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "addwater";
> +  version = "1.1.3";
> +  # built with meson, not a python format
> +  format = "other";

```suggestion
  pyproject = false;
```
