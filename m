From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] benchexec: init at 3.21
Date: Sat, 18 May 2024 13:43:29 +0000
Message-ID: <263375.rc1605792398@nixpkgs.nixlore.dev>
In-Reply-To: <263375.rc1605399187@nixpkgs.nixlore.dev>
References: <263375@nixpkgs.nixlore.dev> <263375.rc1605399187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263375#discussion_r1605792398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -251,6 +251,7 @@
>    ./programs/pantheon-tweaks.nix
>    ./programs/partition-manager.nix
>    ./programs/plotinus.nix
> +  ./programs/pqos-wrapper.nix

Oh, then we should keep it
