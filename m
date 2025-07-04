From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 06:59:36 +0000
Message-ID: <422311.rc2184572655@nixpkgs.nixlore.dev>
In-Reply-To: <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev> <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#discussion_r2184572655
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c9/c99sh/package.nix b/pkgs/by-name/c9/c99sh/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +      and C++ files, including rcfile support.
> +    '';
> +    homepage = "https://github.com/RhysU/c99sh";
> +    license = licenses.bsd2;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ yiyu ];
> +    mainProgram = "c99sh";
> +  };

```suggestion
  meta = {
    description = ''
      A shebang-friendly script for "interpreting" single C99, C11,
      and C++ files, including rcfile support.
    '';
    homepage = "https://github.com/RhysU/c99sh";
    license = lib.licenses.bsd2;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ yiyu ];
    mainProgram = "c99sh";
  };
```
