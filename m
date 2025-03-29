From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox_4_2: 4.2.3 -> 4.2.6, nixos/tests/netbox: Adjust tests for Netbox 4.2.5+
Date: Sat, 29 Mar 2025 17:38:49 +0000
Message-ID: <394329.rc2019886659@nixpkgs.nixlore.dev>
In-Reply-To: <394329.rc2019835329@nixpkgs.nixlore.dev>
References: <394329@nixpkgs.nixlore.dev> <394329.rc2019835329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394329#discussion_r2019886659
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_2/package.nix b/pkgs/by-name/ne/netbox_4_2/package.nix
> @@ -14,7 +14,7 @@ let
>  in
>  py.pkgs.buildPythonApplication rec {
>    pname = "netbox";
> -  version = "4.2.3";
> +  version = "4.2.6";

For some reason completely missed this, thanks!
