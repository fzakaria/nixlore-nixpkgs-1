From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sun, 12 Oct 2025 08:13:51 +0000
Message-ID: <415184.rc2423399202@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2423399202
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  meta = {
> +    description = "Studying the topology and geometry of 3-manifolds, with a focus on hyperbolic structures";
> +    changelog = "https://snappy.computop.org/news.html";
> +    mainProgram = "SnapPy";
> +    homepage = "https://snappy.computop.org";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ noiioiu ];

```suggestion
    maintainers = with lib.maintainers; [
      noiioiu
      alejo7797
    ];
```
Can I be added as a maintainer of SnapPy? Bringing it up because https://github.com/NixOS/nixpkgs/pull/435440 got merged!
You'll have to drop some of the commits in this PR since they were included in that one.
