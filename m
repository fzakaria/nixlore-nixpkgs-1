From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xan: init at 0.42.0
Date: Sun, 26 Jan 2025 22:33:08 +0000
Message-ID: <375564.rc1929885652@nixpkgs.nixlore.dev>
In-Reply-To: <375564.patch.d3f0bc0c62df@nixpkgs.nixlore.dev>
References: <375564@nixpkgs.nixlore.dev> <375564.patch.d3f0bc0c62df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375564#discussion_r1929885652
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xan/package.nix b/pkgs/by-name/xa/xan/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "medialab";
> +    repo = "xan";
> +    tag = version;
> +    hash = "sha256-8uNfiPJjZWqtbrBU/LRYM7PI5/4JBqZGe1dtCWArU8M=";
> +  };
> +
> +  cargoHash = "sha256-4OVDiXa8iutoPr816yjMFYa+bC5vZ+iHHrij7uwYUZ0=";
> +  enableParallelBuilding = true;

I'm curious, why is this option necessary? On my machine, the same number of cores is used with or without it and the build finishes at nearly the same times.
