From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penpot-desktop: init at 0.10.0
Date: Sat, 01 Feb 2025 19:37:11 +0000
Message-ID: <377064.rc1938332411@nixpkgs.nixlore.dev>
In-Reply-To: <377064.patch.af541d476aca@nixpkgs.nixlore.dev>
References: <377064@nixpkgs.nixlore.dev> <377064.patch.af541d476aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377064#discussion_r1938332411
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/penpot-desktop/package.nix b/pkgs/by-name/pe/penpot-desktop/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      desktopName = "Penpot";
> +      categories = [ "Graphics" ];
> +    })
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/author-more/penpot-desktop/releases/tag/${src.rev}";
> +    inherit description;

The package description should not start with the package name.
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
