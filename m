From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Mon, 11 Nov 2024 08:58:26 +0000
Message-ID: <353890.rc1836162435@nixpkgs.nixlore.dev>
In-Reply-To: <353890.rc1832439062@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.rc1832439062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r1836162435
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
> +          RestartSec = "60s";

It seems that yes for now modifying it could be a problem.
So I will wait before modifying this and confirm much larger use cases.
This module aims to have an enterprise quality for professional uses perhaps.
So I must be vigilant on this point.
