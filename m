From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prayer: use html-tidy 5.6
Date: Thu, 09 Nov 2023 17:59:51 +0000
Message-ID: <266129.rc1388384330@nixpkgs.nixlore.dev>
In-Reply-To: <266129.patch.d6d0823dff59@nixpkgs.nixlore.dev>
References: <266129@nixpkgs.nixlore.dev> <266129.patch.d6d0823dff59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266129#discussion_r1388384330
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/html-tidy/5.6.nix b/pkgs/tools/text/html-tidy/5.6.nix
> @@ -0,0 +1,42 @@
> [...]
> +    longDescription = ''
> +      HTML Tidy is a command-line tool and C library that can be
> +      used to validate and fix HTML data.
> +    '';
> +    license = licenses.libpng; # very close to it - the 3 clauses are identical
> +    homepage = "http://html-tidy.org";
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [];

The `html-tidy/{default,5.6}.nix` diff is nearly empty, but i see this downgrade has no maintainer. Consider adding yourself, otherwise @edwtjo would you mind maintaining this one in addition to the up to date one?
