From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: drop poetry2nix
Date: Wed, 25 Oct 2023 14:04:21 +0000
Message-ID: <263308.rc1371830846@nixpkgs.nixlore.dev>
In-Reply-To: <263308.rc1371783821@nixpkgs.nixlore.dev>
References: <263308@nixpkgs.nixlore.dev> <263308.rc1371783821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263308#discussion_r1371830846
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nixops/plugins/nixos-modules-contrib.nix b/pkgs/applications/networking/cluster/nixops/plugins/nixos-modules-contrib.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [
> +    nixops
> +  ];
> +
> +  pythonImportsCheck = [ "nixos_modules_contrib" ];
> +
> +  meta = with lib; {
> +    description = "";

Fixed.
