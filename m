From: "Arbel-arad" <Arbel-arad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptographic-id-rs: init at 0.4.1
Date: Sun, 10 Aug 2025 09:49:45 +0000
Message-ID: <394849.rc2265207344@nixpkgs.nixlore.dev>
In-Reply-To: <394849.rc2264635025@nixpkgs.nixlore.dev>
References: <394849@nixpkgs.nixlore.dev> <394849.rc2264635025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394849#discussion_r2265207344
X-GitHub-Login: Arbel-arad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptographic-id-rs/package.nix b/pkgs/by-name/cr/cryptographic-id-rs/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "cryptographic_id";
> +    repo = "cryptographic-id-rs";
> +    tag = "v${finalAttrs.version}";
> +    fetchSubmodules = true;
> +    hash = "sha256-cKy3psFXV5LkUHC9UaF6QOee1kr/OXm1k2LxDCBypOA=";
> +  };
> +
> +  useFetchCargoVendor = true;

done, thanks
