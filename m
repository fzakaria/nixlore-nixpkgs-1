From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Sun, 16 Mar 2025 04:51:40 +0000
Message-ID: <379891.rc1997481729@nixpkgs.nixlore.dev>
In-Reply-To: <379891.patch.8579b43123c3@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev> <379891.patch.8579b43123c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#discussion_r1997481729
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/julec/package.nix b/pkgs/by-name/ju/julec/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      Jule is an effective programming language designed to build efficient, fast, reliable and safe software while maintaining simplicity.
> +      It is a statically typed, compiled language with a syntax influenced by Go, Rust, and C++.
> +    '';
> +    homepage = "https://jule.dev";
> +    changelog = "https://github.com/julelang/manual/releases/tag/jule${finalAttrs.version}";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [

add a `mainProgram = "julec";`
