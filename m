From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Sat, 05 Jul 2025 21:08:22 +0000
Message-ID: <422311.rc2187740419@nixpkgs.nixlore.dev>
In-Reply-To: <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev> <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#discussion_r2187740419
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c9/c99sh/package.nix b/pkgs/by-name/c9/c99sh/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      --replace-fail -cc -${lib.getBin cc}/bin/cc \
> +      --replace-fail -c++ -${lib.getBin cc}/bin/c++
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "A shebang-friendly script for \"interpreting\" single C99, C11, and C++ files, including rcfile support";

```suggestion
    description = "Shebang-friendly script for \"interpreting\" single C99, C11, and C++ files, including rcfile support";
```
