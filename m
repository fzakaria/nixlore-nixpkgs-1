From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazylibrarian: init at 0-unstable-2025-07-08
Date: Sat, 04 Apr 2026 17:41:30 +0000
Message-ID: <423722.rc3035846221@nixpkgs.nixlore.dev>
In-Reply-To: <423722.patch.45e594186aae@nixpkgs.nixlore.dev>
References: <423722@nixpkgs.nixlore.dev> <423722.patch.45e594186aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423722#discussion_r3035846221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazylibrarian/package.nix b/pkgs/by-name/la/lazylibrarian/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +      inherit pname version;
> +      hash = "sha256-LmWP7bnK5IVid255qS2NGOmyKzGpUl3xsO5vi5uJI88=";
> +    };
> +
> +    build-system = with python3Packages; [
> +      setuptools
> +      setuptools-git-versioning
> +      wheel

```suggestion
```
