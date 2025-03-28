From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream: init at 2.4.1
Date: Fri, 28 Mar 2025 17:52:38 +0000
Message-ID: <383451.rc2019099861@nixpkgs.nixlore.dev>
In-Reply-To: <383451.rc2019085380@nixpkgs.nixlore.dev>
References: <383451@nixpkgs.nixlore.dev> <383451.rc2019085380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383451#discussion_r2019099861
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    patch
> +    python3Packages.cython
> +  ];
> +
> +  nativeBuildInputs = with python3Packages; [
> +    bubblewrap
> +    pdm-pep517
> +    setuptools-scm

I guess only `setuptools-scm`. One good way to learn is to search in `nixpkgs` for `setuptools-scm` and see where it is mostly used.
