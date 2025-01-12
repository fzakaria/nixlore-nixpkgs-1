From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-geometry-change: init at 1.5
Date: Sun, 12 Jan 2025 11:42:35 +0000
Message-ID: <373151.rc1912431180@nixpkgs.nixlore.dev>
In-Reply-To: <373151.patch.a34c17f367e8@nixpkgs.nixlore.dev>
References: <373151@nixpkgs.nixlore.dev> <373151.patch.a34c17f367e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373151#discussion_r1912431180
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/third-party/kde-geometry-change/default.nix b/pkgs/kde/third-party/kde-geometry-change/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "peterfajdiga";
> +    repo = "kwin4_effect_geometry_change";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-H3cslx6ceAJGXSa0+gNzmUINRoLeYODhGt4pSFfgNbQ=";
> +  };
> +
> +  nativeBuildInputs = [
> +    nodejs

Why is node necessary here then?
