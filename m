From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: support dm-verity
Date: Wed, 04 Sep 2024 16:37:59 +0000
Message-ID: <336983.rc1744108485@nixpkgs.nixlore.dev>
In-Reply-To: <336983.rc1742310032@nixpkgs.nixlore.dev>
References: <336983@nixpkgs.nixlore.dev> <336983.rc1742310032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336983#discussion_r1744108485
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dm-verity.nix b/nixos/tests/dm-verity.nix
> @@ -0,0 +1,239 @@
> [...]
> +      system.image.version = imageVersion;
> +
> +      fileSystems = lib.mkForce { };
> +      virtualisation.fileSystems = lib.mkForce { };
> +
> +      # Provides 'veritysetup' to check if the verity-protected device
> +      # has been mapped correctly.
> +      environment.systemPackages = with pkgs; [ cryptsetup ];

Huh. I'll put it down in my curiosity notebook.
