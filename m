From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ashell: init at 0.3.1
Date: Mon, 06 Jan 2025 06:51:51 +0000
Message-ID: <366601.rc1903742424@nixpkgs.nixlore.dev>
In-Reply-To: <366601.patch.c6f2f8b736c3@nixpkgs.nixlore.dev>
References: <366601@nixpkgs.nixlore.dev> <366601.patch.c6f2f8b736c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366601#discussion_r1903742424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ashell/package.nix b/pkgs/by-name/as/ashell/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "MalpenZibo";
> +    repo = "ashell";
> +    tag = version;
> +    hash = "sha256-QZe67kjyHzJkZFoAOQhntYsHvvuM6L1y2wtGYTwizd4=";
> +  };
> +  cargoLock = {
> +    lockFile = "${src}/Cargo.lock";

Please use the new cargoVendor
