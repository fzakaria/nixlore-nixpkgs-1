From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Sun, 25 May 2025 18:11:33 +0000
Message-ID: <394871.rc2106270301@nixpkgs.nixlore.dev>
In-Reply-To: <394871.rc2104332689@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.rc2104332689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2106270301
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaminpar/package.nix b/pkgs/by-name/ka/kaminpar/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Parallel heuristic solver for the balanced k-way graph partitioning problem";
> +    homepage = "https://github.com/KaHIP/KaMinPar";
> +    changelog = "https://github.com/KaHIP/KaMinPar/releases/tag/v${finalAttrs.version}";

`finalAttrs.src.tag` shouldn't be used, see https://github.com/NixOS/nixpkgs/issues/367739
