From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Thu, 31 Oct 2024 21:11:02 +0000
Message-ID: <352558.rc1825167935@nixpkgs.nixlore.dev>
In-Reply-To: <352558.rc1824125111@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.rc1824125111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1825167935
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp $src/jimlib.tcl $out/lib/jimlib/jimlib.tcl
> +    cp $src/pkgIndex.tcl $out/lib/jimlib/pkgIndex.tcl
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://wiki.tcl-lang.org/page/jimlib";
> +    description = "Jimlib is a personal standard library for Jim Tcl.";
> +    license = licenses.mit;

According to dbohdan it's bsd3

> [20:48:31](irc:///%23tcl?timestamp=2024-10-31T20%3A48%3A31.000Z) <[dbohdan[phone]](irc:///dbohdan%5Bphone%5D)> fgaz: You're welcome! I see one of the licenses listed for the package is `lib.licenses.bsd0`. That's 0BSD, a rare public-domain-equivalent license. It is likely not what the developers of `try` (dkf and aku) meant. While I am not sure what particular license they meant by "BSD licensed", I think the safe assumption is `lib.licenses.bsd3`.
