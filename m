From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] angr-management: init at 9.2.130
Date: Mon, 09 Dec 2024 12:31:41 +0000
Message-ID: <360310.rc1875903659@nixpkgs.nixlore.dev>
In-Reply-To: <360310@nixpkgs.nixlore.dev>
References: <360310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360310#discussion_r1875903659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6-qtads/default.nix b/pkgs/development/python-modules/pyside6-qtads/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  build-system = [
> +    # cmake
> +    cmake-build-extension
> +    pyside6
> +    setuptools
> +    setuptools-scm
> +    shiboken6
> +    wheel

```suggestion
```
