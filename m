From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delsum: init at 1.0.0
Date: Fri, 20 Jun 2025 16:21:46 +0000
Message-ID: <418463.rc2159333995@nixpkgs.nixlore.dev>
In-Reply-To: <418463.patch.53156aa1f89b@nixpkgs.nixlore.dev>
References: <418463@nixpkgs.nixlore.dev> <418463.patch.53156aa1f89b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418463#discussion_r2159333995
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delsum/package.nix b/pkgs/by-name/de/delsum/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "8051Enthusiast";
> +    repo = "delsum";
> +    rev = "v${version}";
> +    hash = "sha256-trCH2LIC3hjm3MMEoVGO2AY33eYTfn4N2mm2rOfUwt4=";
> +  };
> +
> +  useFetchCargoVendor = true;

Why was this necessary? A comment could help.
