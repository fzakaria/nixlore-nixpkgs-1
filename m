From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Wed, 18 Jun 2025 10:46:19 +0000
Message-ID: <397611.rc2154286282@nixpkgs.nixlore.dev>
In-Reply-To: <397611.patch.5c40143e100d@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev> <397611.patch.5c40143e100d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#discussion_r2154286282
X-GitHub-Login: Luflosi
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

Can you please provide an explanation why you're making this change?
