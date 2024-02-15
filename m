From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: 0.1.4 -> 0.2.4
Date: Thu, 15 Feb 2024 23:15:03 +0000
Message-ID: <287495.rc1491780295@nixpkgs.nixlore.dev>
In-Reply-To: <287495.patch.94908e262b49@nixpkgs.nixlore.dev>
References: <287495@nixpkgs.nixlore.dev> <287495.patch.94908e262b49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287495#discussion_r1491780295
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -9,22 +9,23 @@
> [...]
>      };
>      x86_64-linux = {
>        url = "https://github.com/spacedriveapp/spacedrive/releases/download/${version}/Spacedrive-linux-x86_64.AppImage";
> -      hash = "sha256-iBdW8iPuvztP0L5xLyVs7/K8yFe7kD7QwdTuKJLhB+c=";
> +      sha256 = "0fc7ad357ac354b1dad7083eed7bbdc9752f865017c4c5413371a939eac5b2ed";
>      };
> -  }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
> +  }.${stdenv.system} or (throw "${name}: ${stdenv.system} is unsupported.");

See the first comment
