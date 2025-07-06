From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icann-rdap: init at 0.0.22
Date: Sun, 06 Jul 2025 12:46:31 +0000
Message-ID: <422729.rc2188245913@nixpkgs.nixlore.dev>
In-Reply-To: <422729.patch.788284bef556@nixpkgs.nixlore.dev>
References: <422729@nixpkgs.nixlore.dev> <422729.patch.788284bef556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422729#discussion_r2188245913
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icann-rdap/package.nix b/pkgs/by-name/ic/icann-rdap/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "icann";
> +    repo = "icann-rdap";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-J8uvFTjFY7YrohxlD7UwzrQUUoHHEb5mzZoQ64XUQHY=";
> +  };
> +
> +  useFetchCargoVendor = true;

TIL: true is the default value....fixed, thanks!
