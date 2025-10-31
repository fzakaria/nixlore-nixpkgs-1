From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Fri, 31 Oct 2025 14:51:58 +0000
Message-ID: <423867.rc2481687073@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2375601132@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2375601132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2481687073
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,744 @@
> [...]
> +    PrivateUsers = true;
> +    ProtectClock = true;
> +    ProtectHostname = true;
> +    ProtectKernelLogs = true;
> +    ProtectKernelModules = true;
> +    ProtectKernelTunables = true;
> +    ProtectControlGroups = true;
> +    RestrictAddressFamilies = [

fair. You could be the first though :)))
