From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] penpot-desktop: init at 0.10.0
Date: Sun, 02 Feb 2025 00:02:33 +0000
Message-ID: <377064.rc1938369086@nixpkgs.nixlore.dev>
In-Reply-To: <377064.rc1938342533@nixpkgs.nixlore.dev>
References: <377064@nixpkgs.nixlore.dev> <377064.rc1938342533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377064#discussion_r1938369086
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/penpot-desktop/package.nix b/pkgs/by-name/pe/penpot-desktop/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      comment = description;
> +      desktopName = "Penpot";
> +      categories = [ "Graphics" ];
> +    })
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/author-more/penpot-desktop/releases/tag/${src.rev}";

Nevermind, `${version}` is a better fit here
