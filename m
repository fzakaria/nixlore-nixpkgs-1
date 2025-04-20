From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstar: 2024.09.05 -> 2025.03.25
Date: Sun, 20 Apr 2025 15:26:04 +0000
Message-ID: <374917.rc2051749264@nixpkgs.nixlore.dev>
In-Reply-To: <374917.patch.4fe4ed760230@nixpkgs.nixlore.dev>
References: <374917@nixpkgs.nixlore.dev> <374917.patch.4fe4ed760230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374917#discussion_r2051749264
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fstar/z3/default.nix b/pkgs/by-name/fs/fstar/z3/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +          rev = "z3-${version}";
> +          hash = "sha256-odwalnF00SI+sJGHdIIv4KapFcfVVKiQ22HFhXYtSvA=";
> +        };
> +      });
> +
> +  fstarOldZ3Version = "4.8.5";
> +  fstarOldZ3 =
> +    if z3.version == fstarNewZ3Version then

Should this be `fstarNewZ3Version`, or `fstarOldZ3Version`?
