From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Wed, 03 Jan 2024 13:07:46 +0000
Message-ID: <278373.rc1440434130@nixpkgs.nixlore.dev>
In-Reply-To: <278373.r1802003490@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.r1802003490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1440434130
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Parse-Win32Registry/default.nix b/pkgs/development/perl-modules/Parse-Win32Registry/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Module for parsing Windows Registry files";
> +    mainProgram = "Parse-Win32Registry";
> +    homepage = "https://metacpan.org/pod/Parse::Win32Registry";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = with platforms; linux ++ darwin;
> +    license = with licenses; gpl1Plus;

Uses the [same Perl5 license,](https://metacpan.org/pod/Parse::Win32Registry#COPYRIGHT-AND-LICENSE) so 

```suggestion
    license = with licenses; [ artistic1 gpl1Plus ];
```
