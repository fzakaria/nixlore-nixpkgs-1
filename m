From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Wed, 27 Aug 2025 18:42:23 +0000
Message-ID: <415184.rc2305010089@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.0fa084b39071@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.0fa084b39071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2305010089
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkgl/package.nix b/pkgs/by-name/tk/tkgl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +                 "install: all install-binaries"
> +    substituteInPlace configure.ac \
> +      --replace-fail "-arch x86_64 -arch arm64" ""
> +  '';
> +
> +  configureFlags = [
> +    "--with-tcl=${lib.getLib tcl}/lib"
> +    "--with-tclinclude=${lib.getDev tcl}/include"

```suggestion
```
Taken care of by `tcl.mkTclDerivation`.
