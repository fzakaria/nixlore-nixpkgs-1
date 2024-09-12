From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Thu, 12 Sep 2024 14:04:40 +0000
Message-ID: <336801.rc1756943034@nixpkgs.nixlore.dev>
In-Reply-To: <336801.rc1730348981@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.rc1730348981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1756943034
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  doCheck = true;
> +  meta = {
> +    description = "The Python <-> Objective-C Bridge with bindings for macOS frameworks";
> +    homepage = "https://pypi.org/project/pyobjc-core/";
> +    platforms = lib.platforms.darwin;
> +  };
> +  # Help derived packages to use dependencies as they were in pyobjc-core
> +  passthru = {

did that
