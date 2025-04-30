From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghmap: init at 1.0.2
Date: Wed, 30 Apr 2025 06:06:47 +0000
Message-ID: <402900.rc2067912542@nixpkgs.nixlore.dev>
In-Reply-To: <402900.patch.9971cc7a0e63@nixpkgs.nixlore.dev>
References: <402900@nixpkgs.nixlore.dev> <402900.patch.9971cc7a0e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402900#discussion_r2067912542
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghmap/package.nix b/pkgs/by-name/gh/ghmap/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "A Python tool for mapping GitHub events to contributor activities";
> +    homepage = "https://github.com/uhourri/ghmap";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ drupol ];
> +    mainProgram = "ghmap";

Have you tried adding `versionCheckHook`?
