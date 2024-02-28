From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxml: init at 0.20.3
Date: Wed, 28 Feb 2024 12:00:55 +0000
Message-ID: <292024.rc1505838349@nixpkgs.nixlore.dev>
In-Reply-To: <292024.patch.184edcc5d4e8@nixpkgs.nixlore.dev>
References: <292024@nixpkgs.nixlore.dev> <292024.patch.184edcc5d4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292024#discussion_r1505838349
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gx/gxml/package.nix b/pkgs/by-name/gx/gxml/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "gxml";
> +    rev = version;
> +    hash = "sha256-GlctGxsLyQ2kPV3oBmusRiouG4PPncBTh3vgxhVaQOo=";
> +  };
> +
> +  outputs = [ "out" "dev" "devdoc" ];

GNOME packages prefer having the `outputs` attribute between `version` and `src` see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887 and https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md.
