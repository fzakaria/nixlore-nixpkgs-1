From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Thu, 07 Nov 2024 10:59:19 +0000
Message-ID: <353890.rc1832479944@nixpkgs.nixlore.dev>
In-Reply-To: <353890.rc1832450938@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.rc1832450938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r1832479944
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,597 @@
> [...]
> +        description = "IP address to bind to.";
> +      };
> +
> +      ipBind = lib.mkOption {
> +        type = lib.types.str;
> +        default = "";
> +        description = "IP address to bind to. If empty, defaults to same as ip.";
> +      };

Is not the same.
That is strange but is options implemented by seaweeds.
But that help to use private & public ip
