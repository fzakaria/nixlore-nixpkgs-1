From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Thu, 07 Nov 2024 11:04:30 +0000
Message-ID: <353890.rc1832486804@nixpkgs.nixlore.dev>
In-Reply-To: <353890.rc1832441209@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.rc1832441209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r1832486804
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,597 @@
> [...]
> +              }
> +          '';
> +          User = "seaweedfs";
> +          Group = "seaweedfs";
> +          StateDirectory = "seaweedfs";
> +          RuntimeDirectory = "seaweedfs";
> +          Restart = "always";
> +          RestartSec = "45s";

Have increase time for help cluster 10s is too speed.
So have set 30s master 45s volume 60s filer.
