From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] xen: 4.19.2 -> 4.19.3-unstable-2025-07-09
Date: Wed, 09 Jul 2025 16:42:37 +0000
Message-ID: <423516.rc2195484147@nixpkgs.nixlore.dev>
In-Reply-To: <423516.patch.686b0ba39d7e@nixpkgs.nixlore.dev>
References: <423516@nixpkgs.nixlore.dev> <423516.patch.686b0ba39d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423516#discussion_r2195484147
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -1,46 +1,11 @@
> [...]
> -    (fetchpatch {
> -      url = "https://xenbits.xenproject.org/xsa/xsa470.patch";
> -      hash = "sha256-zhMZ6pCZtt0ocgsMFVqthMaof46lMMTaYmlepMXVJqM=";
> -    })
> -  ];
> -  rev = "f3362182e028119e5ca2ab37e5628b9fa6d21254";
> -  hash = "sha256-c6LXYJ61umJb/r5/utwBWLAfy+tIvpK7QLjI3zKfr6Y=";
> +  version = "4.19.3-pre";

Should this then be something like `4.19.2-unstabel-YYYY-MM-DD` instead? Or do they actually have this as a tag/rev?
