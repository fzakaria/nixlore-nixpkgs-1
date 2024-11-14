From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 17:04:48 +0000
Message-ID: <355785.rc1842600122@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842572920@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842572920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842600122
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/package.nix b/pkgs/by-name/po/porn-vault/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      rev = version;
> +      hash = "sha256-UauA5mZi5a5QF7d17pKSzvyaWbeSuFjBrXEAxR3wNkk=";
> +    };
> +
> +    cargoHash = "sha256-y0bV83bnuSALwvRD8ztOiBE6LSg3Hx6HKSjvQPEkvIQ=";
> +    cargoPatches = [ ./add-Cargo.lock.patch ];
> +
> +    meta = with lib; {

Will do, honestly I hate the entire “with” thing on nix
