From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 08 Sep 2025 19:14:39 +0000
Message-ID: <415184.rc2331145473@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.0fa084b39071@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.0fa084b39071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2331145473
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkgl/package.nix b/pkgs/by-name/tk/tkgl/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  configureFlags = [
> +    "--with-tk=${lib.getLib tk}/lib"
> +    "--with-tkinclude=${lib.getDev tk}/include"
> +  ];
> +
> +  installTargets = [
> +    "all"

```suggestion
```
I don't think we ought to include this target in the `installPhase`.
