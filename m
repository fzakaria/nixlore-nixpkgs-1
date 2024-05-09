From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blendfarm: init at 1.1.6; nixos/blendfarm: init
Date: Thu, 09 May 2024 22:24:06 +0000
Message-ID: <306516.rc1596044722@nixpkgs.nixlore.dev>
In-Reply-To: <306516.patch.f312bdb5d72a@nixpkgs.nixlore.dev>
References: <306516@nixpkgs.nixlore.dev> <306516.patch.f312bdb5d72a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306516#discussion_r1596044722
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/blenderfarm.nix b/nixos/modules/services/misc/blenderfarm.nix
> @@ -0,0 +1,141 @@
> [...]
> +    BasicSecurityPasswordFile = lib.mkOption {
> +      description = ''Path to the password file the client needs to connect to the server.
> +      The password must not contain a forward slash.'';
> +      default = null;
> +      type = nullOr str;
> +    };
> +
> +    blenderVersion = lib.mkPackageOption pkgs "blender" { };

`blenderPackage` sounds more apropos
