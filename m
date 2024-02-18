From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 18 Feb 2024 22:30:34 +0000
Message-ID: <287399.rc1493861649@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1493861649
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,77 @@
> [...]
> +      description = ''
> +        Configuration for logiops.
> +
> +        See <https://github.com/PixlOne/logiops/wiki/Configuration> for more details.
> +        Also see <https://github.com/PixlOne/logiops/blob/main/logid.example.cfg> for an example config.
> +      '';
> +      default = { };
> +    };

[Include an `example`?](https://github.com/NixOS/nixpkgs/pull/167388/files#diff-4901e9f55360e41708b8b543b7f76794f951ce45d443d1fbf4b405603f5f8a21R18)
