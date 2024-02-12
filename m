From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmax: init at 4.5.2
Date: Mon, 12 Feb 2024 00:38:29 +0000
Message-ID: <285338.rc1485699838@nixpkgs.nixlore.dev>
In-Reply-To: <285338.rc1478388968@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev> <285338.rc1478388968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338#discussion_r1485699838
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmax/package.nix b/pkgs/by-name/km/kmax/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "paulgazz";
> +    repo = "kmax";
> +    rev = "v${version}";
> +    hash = "sha256-fNs/i8kjc3P6XvX5lvSvNLfhoetr0plNVG+KcRD/Otc=";
> +  };
> +in
> +python3Packages.buildPythonPackage {
> +  inherit pname version src;

I will decline here, at least until finalAttrs design pattern be more ubiquitous.
