From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Fri, 07 Feb 2025 22:37:33 +0000
Message-ID: <379891.rc1947282819@nixpkgs.nixlore.dev>
In-Reply-To: <379891.r2602991211@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev> <379891.r2602991211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#discussion_r1947282819
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/julec/package.nix b/pkgs/build-support/julec/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  meta = with lib; {
> +    description = "The Jule Programming Language Compiler";
> +    longDescription = ''
> +      Jule is an effective programming language designed to build efficient, fast, reliable and safe software while maintaining simplicity.
> +      It is a statically typed, compiled language with a syntax influenced by Go, Rust, and C++.
> +    '';
> +    homepage = "https://jule.dev";
> +    license = licenses.bsd3;

add changelog
