From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beets: 2.3.0 -> 2.3.1
Date: Thu, 15 May 2025 11:32:22 +0000
Message-ID: <407003.rc2090962326@nixpkgs.nixlore.dev>
In-Reply-To: <407003.rc2089201234@nixpkgs.nixlore.dev>
References: <407003@nixpkgs.nixlore.dev> <407003.rc2089201234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407003#discussion_r2090962326
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -31,25 +31,25 @@ lib.makeExtensible (
> [...]
>          owner = "beetbox";
>          repo = "beets";
> -        rev = "250b0da900c095a09bedc1a0717381010c01a3c6";
> -        hash = "sha256-mH3m2O+q5Ys9DJD3ulmhViyf/VPEpHevjmNerVe327s=";
> +        rev = "d487d675b9115672c484eab8a6729b1f0fd24b68";
> +        hash = "sha256-INxL2XDn8kwRYYcZATv/NdLmAtfQvxVDWKB1OYo8dxY=";
>        };
>      };

Good point. Looking at the git log it seems that `beets-unstable` is indeed regularly updated, so I'd say keeping it is probably a good idea.
