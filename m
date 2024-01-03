From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Wed, 03 Jan 2024 17:12:29 +0000
Message-ID: <278373.rc1440693511@nixpkgs.nixlore.dev>
In-Reply-To: <278373.rc1440437700@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.rc1440437700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1440693511
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Parse-Win32Registry/default.nix b/pkgs/development/perl-modules/Parse-Win32Registry/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  buildInputs = [ perl ];
> +
> +  meta = with lib; {
> +    description = "Module for parsing Windows Registry files";
> +    mainProgram = "Parse-Win32Registry";
> +    homepage = "https://metacpan.org/pod/Parse::Win32Registry";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = with platforms; linux ++ darwin;

```suggestion
```
