From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Wed, 05 Mar 2025 04:11:26 +0000
Message-ID: <386060.rc1980658624@nixpkgs.nixlore.dev>
In-Reply-To: <386060.patch.9b7d65ad87ab@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev> <386060.patch.9b7d65ad87ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#discussion_r1980658624
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -335,6 +335,24 @@ in
>            include ${cfg.lxcPackage}/etc/apparmor.d/lxc-containers
>          '';
>        };
> +      includes."abstractions/base" = ''

```suggestion
      includes."abstractions/incus" = ''
```

base seems generic, was that chosen for a reason?
