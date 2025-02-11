From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Tue, 11 Feb 2025 05:53:58 +0000
Message-ID: <375260.rc1950267172@nixpkgs.nixlore.dev>
In-Reply-To: <375260.rc1950260401@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev> <375260.rc1950260401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#discussion_r1950267172
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vw/vwifi/package.nix b/pkgs/by-name/vw/vwifi/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Raizo62";
> +    repo = "vwifi";
> +    rev = "18c320b1b92bea241ad801d05e0f2b4748478fd9";
> +    hash = "sha256-rlwBO5/xyr8KjvacxYt7dBrV1noXhwBJaElGhmM/eWU=";
> +  };
> +
> +  patches = [ ./makefile-65535.patch ];

@asappia I think I accidentally didn't add this comment to the review, my bad
