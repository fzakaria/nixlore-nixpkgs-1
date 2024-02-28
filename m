From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capslock: init at 0.1.1
Date: Wed, 28 Feb 2024 06:12:49 +0000
Message-ID: <278968.rc1505411668@nixpkgs.nixlore.dev>
In-Reply-To: <278968.rc1443652442@nixpkgs.nixlore.dev>
References: <278968@nixpkgs.nixlore.dev> <278968.rc1443652442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278968#discussion_r1505411668
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capslock/package.nix b/pkgs/by-name/ca/capslock/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Capability analysis CLI for Go packages that informs users of which privileged operations a given package can access";
> +    homepage = "https://github.com/google/capslock";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "capslock";
> +    maintainers = with lib.maintainers; [ katexochen ];

Revisiting this, this isn't needed, as `buildGoModule` sets the platform per default.
