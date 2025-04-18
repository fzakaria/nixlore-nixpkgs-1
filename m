From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iv: drop
Date: Fri, 18 Apr 2025 07:47:15 +0000
Message-ID: <399622.rc2050290687@nixpkgs.nixlore.dev>
In-Reply-To: <399622.rc2049813571@nixpkgs.nixlore.dev>
References: <399622@nixpkgs.nixlore.dev> <399622.rc2049813571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399622#discussion_r2050290687
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -848,6 +848,7 @@ mapAliases {
>    isl_0_17 = throw "isl_0_17 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-11-20
>    iso-flags-png-320x420 = lib.warnOnInstantiate "iso-flags-png-320x420 has been renamed to iso-flags-png-320x240" iso-flags-png-320x240; # Added 2024-07-17
>    itktcl = tclPackages.itktcl; # Added 2024-10-02
> +  iv = throw "iv has been removed as it was no longer required for neuron and broken";

Thanks!
