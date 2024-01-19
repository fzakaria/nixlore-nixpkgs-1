From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 19 Jan 2024 12:28:13 +0000
Message-ID: <275730.rc1458929083@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1458231971@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1458231971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1458929083
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,86 @@
> [...]
> +        Configuration for ctrld, see
> +        <https://github.com/Control-D-Inc/ctrld/blob/release-branch-v${pkgs.ctrld.version}/docs/config.md>
> +      '';
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    networking.nameservers = mkDefault [ "127.0.0.1" ];

Ok. Done.
