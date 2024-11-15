From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyldavis: init at 3.4.1
Date: Fri, 15 Nov 2024 21:19:24 +0000
Message-ID: <354505.rc1844512914@nixpkgs.nixlore.dev>
In-Reply-To: <354505.rc1843002184@nixpkgs.nixlore.dev>
References: <354505@nixpkgs.nixlore.dev> <354505.rc1843002184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354505#discussion_r1844512914
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyldavis/default.nix b/pkgs/development/python-modules/pyldavis/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    "pyLDAvis.gensim_models"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/bmabey/pyLDAvis";
> +    description = "Python library for interactive topic model visualization";
> +    maintainers = with lib.maintainers; [ gm6k ];
> +    license = licenses.bsd3;

I was under the impression that `platforms` is for packages with binaries. Since its pure Python, there should be no restrictions.

Added both.
