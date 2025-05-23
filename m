From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Fri, 23 May 2025 00:01:13 +0000
Message-ID: <402220.rc2103582073@nixpkgs.nixlore.dev>
In-Reply-To: <402220.rc2091427223@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev> <402220.rc2091427223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#discussion_r2103582073
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +      filelock
> +      pillow
> +      psutil
> +      pygobject3
> +      pynput
> +      requests
> +      vdf
> +    ]

Interesting. I bet there are others with this same issue. Not sure if this warrants a tree wide fix.

Found one [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/bo/bottles-unwrapped/package.nix).
