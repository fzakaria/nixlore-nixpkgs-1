From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perforator: init at 0.0.1
Date: Tue, 10 Jun 2025 18:01:12 +0000
Message-ID: <379022.rc2138493436@nixpkgs.nixlore.dev>
In-Reply-To: <379022.patch.e778364274d9@nixpkgs.nixlore.dev>
References: <379022@nixpkgs.nixlore.dev> <379022.patch.e778364274d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379022#discussion_r2138493436
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perforator/package.nix b/pkgs/by-name/pe/perforator/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +      "pkgs/by-name/pe/perforator/manifest.json"
> +      "--targets"
> +    ]
> +    ++ targets
> +    ++ [ "--platforms" ]
> +    ++ lib.mapAttrsToList (k: v: k) platforms;
> +
> +  meta = {

Consider adding yourself to maintainers.
