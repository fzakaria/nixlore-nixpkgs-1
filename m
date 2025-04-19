From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smeagol: init at 0.5.0
Date: Sat, 19 Apr 2025 17:25:59 +0000
Message-ID: <399974.rc2051537322@nixpkgs.nixlore.dev>
In-Reply-To: <399974.rc2051503453@nixpkgs.nixlore.dev>
References: <399974@nixpkgs.nixlore.dev> <399974.rc2051503453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399974#discussion_r2051537322
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smeagol/package.nix b/pkgs/by-name/sm/smeagol/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "AustinWise";
> +    repo = "smeagol";
> +    tag = finalAttrs.version;
> +    hash = "sha256-ILZ4TRL5yRGZuyyNPIpMgnlBGQAwbtTFlTaN3UYb5ls=";
> +  };
> +
> +  useFetchCargoVendor = true;

Thanks for the catch!
Line removed and rebased onto the latest master.
