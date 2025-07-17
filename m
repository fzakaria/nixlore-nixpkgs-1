From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authentik,authentik.outposts.{ldap,radius,proxy}: 2025.4.1 -> 2024.6.4
Date: Thu, 17 Jul 2025 12:05:42 +0000
Message-ID: <424713.rc2213158729@nixpkgs.nixlore.dev>
In-Reply-To: <424713.patch.dd8a23dab0b4@nixpkgs.nixlore.dev>
References: <424713@nixpkgs.nixlore.dev> <424713.patch.dd8a23dab0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424713#discussion_r2213158729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -218,7 +302,7 @@ let
>              --replace-fail '/blueprints' "$out/blueprints" \
>              --replace-fail './media' '/var/lib/authentik/media'
>            substituteInPlace pyproject.toml \
> -            --replace-fail '"dumb-init",' "" \
> +            --replace-fail '"dumb-init==1.2.5.post1",' "" \

Could we use relaxDeps instead?
