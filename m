From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: add new implementation
Date: Wed, 08 May 2024 15:11:14 +0000
Message-ID: <308801.rc1594208846@nixpkgs.nixlore.dev>
In-Reply-To: <308801@nixpkgs.nixlore.dev>
References: <308801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308801#discussion_r1594208846
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration-ng/default.nix b/nixos/modules/system/activation/switch-to-configuration-ng/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  systemd,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "switch-to-configuration";
> +  version = "0.1.0";
> +
> +  src = ./.;

please see #301014
