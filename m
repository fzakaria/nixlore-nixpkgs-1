From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.autoprefixer: Migrate from node-packages
Date: Fri, 05 Jul 2024 17:51:39 +0000
Message-ID: <322503.rc1667028165@nixpkgs.nixlore.dev>
In-Reply-To: <322503.rc1665119286@nixpkgs.nixlore.dev>
References: <322503@nixpkgs.nixlore.dev> <322503.rc1665119286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322503#discussion_r1667028165
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoprefixer/package.nix b/pkgs/by-name/au/autoprefixer/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    mv bin/ $out
> +    mv lib/ $out
> +    mv node_modules/ $out
> +    mv data/ $out
> +    mv package.json $out
> +  '';
> +
> +  fixupPhase = ''

Fixed
