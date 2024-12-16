From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Mon, 16 Dec 2024 08:55:50 +0000
Message-ID: <357523.rc1886422623@nixpkgs.nixlore.dev>
In-Reply-To: <357523.rc1885371182@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev> <357523.rc1885371182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#discussion_r1886422623
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/hot-resize.nix b/nixos/modules/services/system/hot-resize.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +        echo "Current size:"
> +        df -h "$mountpoint"
> +        echo "---"
> +      }
> +
> +      process_device "$@"
> +    '';

Hi,

Yes i can if you want ?
If you think is really needed.

Best Regards
