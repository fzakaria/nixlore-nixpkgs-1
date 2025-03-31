From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptographic-id-rs: init at 0.4.1
Date: Mon, 31 Mar 2025 12:33:28 +0000
Message-ID: <394849.rc2020951885@nixpkgs.nixlore.dev>
In-Reply-To: <394849.patch.f69cff9ccc0c@nixpkgs.nixlore.dev>
References: <394849@nixpkgs.nixlore.dev> <394849.patch.f69cff9ccc0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394849#discussion_r2020951885
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptographic-id-rs/package.nix b/pkgs/by-name/cr/cryptographic-id-rs/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "cryptographic-id-rs";
> +  version = "0.4.1";
> +
> +  src = fetchgit {
> +    url = "https://gitlab.com/cryptographic_id/cryptographic-id-rs";
> +    rev = "v${version}";
> +    hash = "sha256-cKy3psFXV5LkUHC9UaF6QOee1kr/OXm1k2LxDCBypOA=";
> +    fetchSubmodules = true;

is this needed?
