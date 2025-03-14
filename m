From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Fri, 14 Mar 2025 16:05:02 +0000
Message-ID: <376176.rc1995843632@nixpkgs.nixlore.dev>
In-Reply-To: <376176.patch.6f1cd5908696@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev> <376176.patch.6f1cd5908696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#discussion_r1995843632
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grist-core/package.nix b/pkgs/by-name/gr/grist-core/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-8/voGPKKlhTBAjBRLatg5Sf98hTSnKdice+Fhy73wTA=";
> +  };
> +
> +  patches = [
> +    # Upstream PR: https://github.com/gristlabs/grist-core/pull/1402
> +    ./remove-chokidar.patch
> +  ];

Merged in 1.3.3, please update and remove the vendored patch.
