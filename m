From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Sat, 07 Jun 2025 17:41:37 +0000
Message-ID: <412880.rc2134038747@nixpkgs.nixlore.dev>
In-Reply-To: <412880.rc2133017855@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev> <412880.rc2133017855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#discussion_r2134038747
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix b/pkgs/by-name/cr/crowdsec-firewall-bouncer/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "crowdsecurity";
> +    repo = "cs-firewall-bouncer";
> +    rev = "v${version}";
> +    hash = "sha256-4fxxAW2sXGNxjsc75fd499ciuN8tjGqlpRIaHYUXwQ0=";
> +  };
> +
> +  vendorHash = "sha256-Bhp6Z2UlCJ32vdc3uINCGleZFP2WeUn/XK+Q29szUzQ=";
> +

I sadly have no experience in go and by far not as much experience in nix as you do so I don't know what the best way would be either but if it works... I mean, that can be changed later anyhow.
