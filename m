From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmap: init at 0.36-unstable-2024-08-20
Date: Thu, 11 Jul 2024 13:41:11 +0000
Message-ID: <320346.rc1674039596@nixpkgs.nixlore.dev>
In-Reply-To: <320346.patch.a10481869e41@nixpkgs.nixlore.dev>
References: <320346@nixpkgs.nixlore.dev> <320346.patch.a10481869e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320346#discussion_r1674039596
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsmap/package.nix b/pkgs/by-name/dn/dnsmap/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchFromGitHub rec {
> +    owner = "resurrecting-open-source-projects";
> +    repo = "dnsmap";
> +    rev = "b5b4b1a7764e141f2551584d9fad3a973951eafe";
> +    hash = "sha256-RTZe0kb/Fq9kIdnHQO//OP+Uop2Z5r22Z7+rQdCFsl4=";
> +  };
> +

> strictDeps = true;

(Always have this for `stdenv.mkDerivation`. This should be the default.)
