From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Sat, 21 Jun 2025 14:17:46 +0000
Message-ID: <397611.rc2160049389@nixpkgs.nixlore.dev>
In-Reply-To: <397611.rc2154286282@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev> <397611.rc2154286282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#discussion_r2160049389
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -29,7 +29,7 @@
>    yosys-ghdl,
>    yosys-symbiflow,
>    nix-update-script,
> -  enablePython ? true, # enable python binding
> +  enablePython ? false, # enable python binding

I can't remember exactly... Maybe just to test if this was helping with building the package.
I'll revert it.
