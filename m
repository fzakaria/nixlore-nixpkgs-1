From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cppcheck: 2.14.1 -> 2.14.2 + reformat
Date: Wed, 19 Jun 2024 19:19:23 +0000
Message-ID: <321091.rc1646618306@nixpkgs.nixlore.dev>
In-Reply-To: <321091.patch.3ce10ce5559e@nixpkgs.nixlore.dev>
References: <321091@nixpkgs.nixlore.dev> <321091.patch.3ce10ce5559e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321091#discussion_r1646618306
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
> @@ -73,13 +82,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      longDescription = ''
>        Check C/C++ code for memory leaks, mismatching allocation-deallocation,
>        buffer overruns and more.
>      '';
> -    maintainers = with lib.maintainers; [ joachifm paveloom ];
> +    homepage = "http://cppcheck.sourceforge.net";
> +    license = lib.licenses.gpl3Plus;
>      platforms = lib.platforms.unix;

```suggestion
```
