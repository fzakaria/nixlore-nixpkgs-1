From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 12 Feb 2024 01:10:16 +0000
Message-ID: <285660.rc1485704939@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1485597084@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1485597084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1485704939
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xppen.nix b/nixos/modules/programs/xppen.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    environment.systemPackages = [
> +      cfg.package
> +    ];
> +
> +    services.udev.packages = [ cfg.package ];
> +
> +    systemd.services.xppen-create-config-dir = {

I'm just not familiar with systemd-tmpfiles that's why I'm asking:)
