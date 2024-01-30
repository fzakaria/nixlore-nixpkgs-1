From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kavita: 0.7.1.4 -> 0.7.13
Date: Tue, 30 Jan 2024 10:45:23 +0000
Message-ID: <281236.rc1470992891@nixpkgs.nixlore.dev>
In-Reply-To: <281236.patch.477dce3b9aac@nixpkgs.nixlore.dev>
References: <281236@nixpkgs.nixlore.dev> <281236.patch.477dce3b9aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281236#discussion_r1470992891
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -27,16 +38,31 @@ in {
> [...]
> +            default = 5000;
> +            type = lib.types.port;
> +            description = lib.mdDoc "Port to bind to.";
> +          };
> +
> +          IpAddresses = lib.mkOption {
> +            default = "0.0.0.0,::";
> +            type = lib.types.commas;

Nice
