From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntpd-rs: harden systemd service
Date: Sat, 15 Feb 2025 18:17:34 +0000
Message-ID: <372009.rc1957169093@nixpkgs.nixlore.dev>
In-Reply-To: <372009.rc1957166078@nixpkgs.nixlore.dev>
References: <372009@nixpkgs.nixlore.dev> <372009.rc1957166078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372009#discussion_r1957169093
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -74,11 +74,64 @@ in
> [...]
> +          "~@module"
> +          "~@mount"
> +          "~@obsolete"
> +          "~@raw-io"
> +          "~@reboot"
> +          "~@resources"
> +          "~@swap"
> +        ];

You are correct, thanks!  I updated the service.
