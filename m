From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aonsoku: init at 0.8.3
Date: Thu, 27 Feb 2025 23:12:44 +0000
Message-ID: <385245.rc1974476552@nixpkgs.nixlore.dev>
In-Reply-To: <385245.patch.071ae0115f7e@nixpkgs.nixlore.dev>
References: <385245@nixpkgs.nixlore.dev> <385245.patch.071ae0115f7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385245#discussion_r1974476552
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    changelog = "https://github.com/victoralvesf/aonsoku/releases/tag/${src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ genga898 ];
> +    mainProgram = "Aonsoku";
> +    badPlatforms = [
> +      # Package webkitgtk_4_1 is marked as broken
> +      lib.systems.inspect.patterns.isDarwin
> +    ];

There's so need for this as the dependency is already marked as broken for `darwin`.
