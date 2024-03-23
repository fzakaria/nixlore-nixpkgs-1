From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: Init at v5.1.3
Date: Sat, 23 Mar 2024 20:44:50 +0000
Message-ID: <275577.rc1536690248@nixpkgs.nixlore.dev>
In-Reply-To: <275577.rc1536661525@nixpkgs.nixlore.dev>
References: <275577@nixpkgs.nixlore.dev> <275577.rc1536661525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275577#discussion_r1536690248
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-slides/default.nix b/pkgs/development/python-modules/manim-slides/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +    # dependency of qtpy (could also be pyqt5)
> +    pyqt6
> +    # avconv is a potential alternative
> +    ffmpeg
> +    # This could also be manimgl, but that is not (yet) packaged
> +    manim
> +  ] ++ lib.lists.optional withGui ipython;

I *think* I have the dependencies sorted out correctly now. But I'm not so sure about `qtpy`, from the pytoml file, it's just a normal dependency for every use case?
