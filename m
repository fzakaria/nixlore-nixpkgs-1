From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaminpar: init at 3.5.1
Date: Sun, 25 May 2025 18:17:16 +0000
Message-ID: <394871.rc2106271434@nixpkgs.nixlore.dev>
In-Reply-To: <394871.rc2104332689@nixpkgs.nixlore.dev>
References: <394871@nixpkgs.nixlore.dev> <394871.rc2104332689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394871#discussion_r2106271434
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

if your using rec then it's fine b/c it won't be effected by overrides
