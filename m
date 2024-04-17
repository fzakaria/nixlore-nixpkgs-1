From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-tools: init at 0.1.2
Date: Wed, 17 Apr 2024 18:33:22 +0000
Message-ID: <304836.rc1569298433@nixpkgs.nixlore.dev>
In-Reply-To: <304836.patch.5f085b48fb3a@nixpkgs.nixlore.dev>
References: <304836@nixpkgs.nixlore.dev> <304836.patch.5f085b48fb3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304836#discussion_r1569298433
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tools/package.nix b/pkgs/by-name/md/mdbook-tools/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mcmah309";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-AQShxdXViRS7em9afIpxsS/pCrpXyT72p5K02sWicyw=";
> +  };
> +
> +  cargoSha256 = "sha256-fyFQXMmG4GtXxR2c8YMHTdpd12vMOmMUO9vpaNe0sUY=";

```suggestion
  cargoHash = "sha256-fyFQXMmG4GtXxR2c8YMHTdpd12vMOmMUO9vpaNe0sUY=";
```
