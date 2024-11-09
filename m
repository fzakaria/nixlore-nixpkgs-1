From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hullcaster: init at 0.1.2
Date: Sat, 09 Nov 2024 22:44:25 +0000
Message-ID: <354765.rc1835539852@nixpkgs.nixlore.dev>
In-Reply-To: <354765.patch.837d651b6ade@nixpkgs.nixlore.dev>
References: <354765@nixpkgs.nixlore.dev> <354765.patch.837d651b6ade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354765#discussion_r1835539852
X-GitHub-Login: r-vdp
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

I didn't check in detail, but can we just disable the offending test, and keep the others?
You can look for something like cargoTestFlags or something like that in nixpkgs to see how to do that.
