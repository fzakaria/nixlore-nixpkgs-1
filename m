From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Mon, 10 Feb 2025 07:44:16 +0000
Message-ID: <375260.rc1948531618@nixpkgs.nixlore.dev>
In-Reply-To: <375260.patch.3c86adfe01cc@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev> <375260.patch.3c86adfe01cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#discussion_r1948531618
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vw/vwifi/package.nix b/pkgs/by-name/vw/vwifi/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-rlwBO5/xyr8KjvacxYt7dBrV1noXhwBJaElGhmM/eWU=";
> +  };
> +
> +  patches = [ ./makefile.patch ];
> +
> +  buildInputs = [
> +    libnl
> +    pkg-config

This belongs in nativeBuildInputs
