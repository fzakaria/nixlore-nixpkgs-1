From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sweethome3d: add darwin support
Date: Tue, 04 Feb 2025 12:58:11 +0000
Message-ID: <375760.rc1941118038@nixpkgs.nixlore.dev>
In-Reply-To: <375760@nixpkgs.nixlore.dev>
References: <375760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375760#discussion_r1941118038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/darwin/default.nix b/pkgs/applications/misc/sweethome3d/darwin/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    src
> +    meta
> +    ;
> +
> +  patches = [
> +    ./build-xml.patch
> +    ./config.patch
> +  ];

We should share the patches for both builds otherwise someone updating on linux might brick those without even knowing.
