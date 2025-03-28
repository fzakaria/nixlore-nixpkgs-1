From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream: init at 2.4.1
Date: Fri, 28 Mar 2025 17:49:11 +0000
Message-ID: <383451.rc2019095730@nixpkgs.nixlore.dev>
In-Reply-To: <383451.rc2019085380@nixpkgs.nixlore.dev>
References: <383451@nixpkgs.nixlore.dev> <383451.rc2019085380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383451#discussion_r2019095730
X-GitHub-Login: shymega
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

I'm guessing you mean `pdm-pep517` and `setuptools-scm`? `bubblewrap` would be a `nativeBuildInput`, if I understood the docs correctly for Buildstream.
