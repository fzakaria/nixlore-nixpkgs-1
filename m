From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hullcaster: init at 0.1.2
Date: Sat, 09 Nov 2024 23:47:12 +0000
Message-ID: <354765.rc1835548482@nixpkgs.nixlore.dev>
In-Reply-To: <354765.rc1835539852@nixpkgs.nixlore.dev>
References: <354765@nixpkgs.nixlore.dev> <354765.rc1835539852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354765#discussion_r1835548482
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hullcaster/package.nix b/pkgs/by-name/hu/hullcaster/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev = version;
> +    hash = "sha256-TaELX/xMxm7OTmVnvkgEmdhnVrIlxSNqlE73+I5qxCc=";
> +  };
> +
> +  cargoHash = "sha256-FeIZu/9yEk8U4a1AhqHyJBhpTP453km33FemwfhZckc=";
> +
> +  # workaround to error: Could not create filepath: /homeless-shelter/.local/share
> +  doCheck = false;

thanks, i changed it to skip just the bad test now
