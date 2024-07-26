From: "0z13" <0z13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia-container-toolkit: add device-name-strategy option
Date: Fri, 26 Jul 2024 22:41:47 +0000
Message-ID: <327914.rc1693658951@nixpkgs.nixlore.dev>
In-Reply-To: <327914.rc1693295933@nixpkgs.nixlore.dev>
References: <327914@nixpkgs.nixlore.dev> <327914.rc1693295933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327914#discussion_r1693658951
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix b/nixos/modules/services/hardware/nvidia-container-toolkit/default.nix
> @@ -52,6 +52,15 @@
>          '';
>        };
>  
> +      device-name-strategy = lib.mkOption {
> +        default = [ "index" ];

yes, thanks for catching that one :)
