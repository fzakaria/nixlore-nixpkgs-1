From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: include git in environment.systemPackages
Date: Tue, 30 Jul 2024 12:44:50 +0000
Message-ID: <314424.rc1696900776@nixpkgs.nixlore.dev>
In-Reply-To: <314424.patch.c90aff345685@nixpkgs.nixlore.dev>
References: <314424@nixpkgs.nixlore.dev> <314424.patch.c90aff345685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314424#discussion_r1696900776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
> @@ -46,6 +46,8 @@
>      # Some compression/archiver tools.
>      pkgs.unzip
>      pkgs.zip
> +
> +    config.programs.git.package

This is giving people bad advice. They should set programs.git.enable instead.
