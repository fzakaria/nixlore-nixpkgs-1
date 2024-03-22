From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: Init at v5.1.3
Date: Fri, 22 Mar 2024 11:10:47 +0000
Message-ID: <275577.rc1535415687@nixpkgs.nixlore.dev>
In-Reply-To: <275577.r1954527484@nixpkgs.nixlore.dev>
References: <275577@nixpkgs.nixlore.dev> <275577.r1954527484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275577#discussion_r1535415687
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manim-slides/package.nix b/pkgs/by-name/ma/manim-slides/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pyside6
> +    python-pptx
> +    requests
> +    rich
> +    rtoml
> +    tqdm
> +    # This could also be manimgl, but that is not (yet) packaged
> +    manim

needs explicit manim source (nixpkgs or python?)
ambiguous here
