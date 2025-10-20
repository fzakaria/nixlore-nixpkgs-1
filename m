From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 20 Oct 2025 18:02:18 +0000
Message-ID: <415184.rc2445737640@nixpkgs.nixlore.dev>
In-Reply-To: <415184.rc2423399202@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.rc2423399202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2445737640
X-GitHub-Login: noiioiu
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

Yes.
