From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Wed, 03 Jan 2024 12:06:28 +0000
Message-ID: <278373.rc1440378920@nixpkgs.nixlore.dev>
In-Reply-To: <278373.r1801878107@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.r1801878107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1440378920
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Parse-Win32Registry/default.nix b/pkgs/development/perl-modules/Parse-Win32Registry/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +perlPackages.buildPerlPackage rec {
> +  pname = "Parse-Win32Registry";
> +  version = "1.1";
> +
> +  src = fetchurl {
> +    url = "https://cpan.metacpan.org/authors/id/J/JM/JMACFARLA/Parse-Win32Registry-${version}.tar.gz";

Maybe we can use the standard mirror alias?

```suggestion
    url = "mirror://cpan/authors/id/J/JM/JMACFARLA/Parse-Win32Registry-${version}.tar.gz";
```
