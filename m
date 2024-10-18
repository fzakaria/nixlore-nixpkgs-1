From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Fri, 18 Oct 2024 11:38:37 +0000
Message-ID: <341058.rc1806355004@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1806168094@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1806168094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1806355004
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -23,17 +41,16 @@ in
> [...]
> +      options.boot.isContainer = lib.mkOption {
> +        default = false;
> +        internal = true;
> +      };
>      }
>    ];
>  
> +  options.virtualisation.description = "The maximum disk space allocated to the runner in megabytes";

Yes, not entirely sure where "diskSize" got missing here, tbh. But it's gone entirely now :)
