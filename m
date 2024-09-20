From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: remove `stubdomains` #TODO note
Date: Fri, 20 Sep 2024 13:59:24 +0000
Message-ID: <343111.rc1768682629@nixpkgs.nixlore.dev>
In-Reply-To: <343111.rc1768572061@nixpkgs.nixlore.dev>
References: <343111@nixpkgs.nixlore.dev> <343111.rc1768572061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343111#discussion_r1768682629
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -220,6 +235,56 @@ let
> [...]
> +    {
> +      gmp = extFile "gmp" ".tar.bz2";
> +      lwip = extFile "lwip" ".tar.gz";
> +      newlib = extFile "newlib" ".tar.gz";
> +      pciutils = extFile "pciutils" ".tar.bz2";
> +      polarssl = extFile "polarssl" "-gpl.tgz";
> +      tpm_emulator = extFile "tpm_emulator" ".tar.gz";
> +      zlib = extFile "zlib" ".tar.gz";

I don't know about MiniOS alternatives, correct me if I'm wrong. Does Xen even uses it by default when built with stubdom target?
