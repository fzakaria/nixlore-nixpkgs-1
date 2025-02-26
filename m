From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dhcpcd: fix hostname via DHCP
Date: Wed, 26 Feb 2025 22:07:51 +0000
Message-ID: <385348.rc1972489193@nixpkgs.nixlore.dev>
In-Reply-To: <385348.patch.66db09eb6225@nixpkgs.nixlore.dev>
References: <385348@nixpkgs.nixlore.dev> <385348.patch.66db09eb6225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385348#discussion_r1972489193
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -117,6 +115,22 @@ in
>        '';
>      };
>  
> +    networking.dhcpcd.setHostname = lib.mkOption {
> +      type = lib.types.bool;
> +      default = true;
> +      description = ''
> +          Whenever to set the machine hostname based on the information

I think you mean "Whether" instead of "Whenever" here.
