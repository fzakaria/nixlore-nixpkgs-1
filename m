From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyton312Packages.arelle: 18.3 -> 2.30.25, unbreak, refactor
Date: Tue, 05 Nov 2024 12:46:17 +0000
Message-ID: <337284.rc1829293183@nixpkgs.nixlore.dev>
In-Reply-To: <337284.rc1829212208@nixpkgs.nixlore.dev>
References: <337284@nixpkgs.nixlore.dev> <337284.rc1829212208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337284#discussion_r1829293183
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
> @@ -1,87 +1,161 @@
> [...]
> +        'requires = ["setuptools", "wheel", "setuptools_scm[toml]"]'
> +  '';
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +
> +    # docs

That makes sense, thanks
