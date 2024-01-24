From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Wed, 24 Jan 2024 18:24:20 +0000
Message-ID: <277116.rc1465374214@nixpkgs.nixlore.dev>
In-Reply-To: <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev> <277116.patch.3078b96eb262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#discussion_r1465374214
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  meta = with lib; {
> +    description = "Tools to efficiently copy, remove and link large filesets";
> +    homepage = "https://github.com/wykurz/rcp";
> +    changelog = "https://github.com/wykurz/rcp/releases/tag/v${version}";
> +    license = with licenses; [ mit ];
> +    mainProgram = "rcp";
> +    maintainers = with maintainers; [ wykurz ];
> +  };

Could you please sort meta attributes alphabetically?
