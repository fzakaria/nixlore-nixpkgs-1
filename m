From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Mon, 12 Feb 2024 22:10:18 +0000
Message-ID: <287236.rc1486841131@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.5e9af4a3d09a@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.5e9af4a3d09a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1486841131
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.md b/nixos/modules/services/networking/netbird.md
> @@ -2,55 +2,98 @@
> [...]
>  ## Quickstart {#module-services-netbird-quickstart}
>  
> -The absolute minimal configuration for the netbird daemon looks like this:
> +The absolute minimal configuration for the Netbird client daemon looks like this:
>  
>  ```nix
> -services.netbird.enable = true;
> +services.netbird.clients.default.port = 51820;

The simplest config is still `services.netbird.enable = true;`
