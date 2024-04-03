From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/technitium-dns-server: init module
Date: Wed, 03 Apr 2024 19:18:47 +0000
Message-ID: <298742.rc1550321409@nixpkgs.nixlore.dev>
In-Reply-To: <298742.patch.f126a02f2f68@nixpkgs.nixlore.dev>
References: <298742@nixpkgs.nixlore.dev> <298742.patch.f126a02f2f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298742#discussion_r1550321409
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/technitium-dns-server.nix b/nixos/modules/services/networking/technitium-dns-server.nix
> @@ -0,0 +1,130 @@
> [...]
> +    enable = mkEnableOption "Technitium DNS Server";
> +
> +    package = mkPackageOption pkgs "technitium-dns-server" { };
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = mdDoc ''

mdDoc is no longer needed as it has become the default format. You can remove all of them safely.
