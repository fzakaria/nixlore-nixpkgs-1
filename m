From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] odoo: fix odoo16; add odoo17
Date: Tue, 21 May 2024 20:45:12 +0000
Message-ID: <312060.rc1608931406@nixpkgs.nixlore.dev>
In-Reply-To: <312060.rc1608843724@nixpkgs.nixlore.dev>
References: <312060@nixpkgs.nixlore.dev> <312060.rc1608843724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312060#discussion_r1608931406
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/finance/odoo/odoo16.nix b/pkgs/applications/finance/odoo/odoo16.nix
> @@ -0,0 +1,115 @@
> [...]
> +    hash = "sha256-Ux8RfA7kWLKissBBY5wrfL+aKKw++5BxjP3Vw0JAOsk="; # odoo
> +  };
> +
> +  # needs some investigation
> +  doCheck = false;
> +
> +  makeWrapperArgs = [
> +    "--prefix" "PATH" ":" "${lib.makeBinPath [ wkhtmltopdf rtlcss ]}"

Good question! I'll look into this.
