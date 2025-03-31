From: "Arbel-arad" <Arbel-arad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptographic-id-rs: init at 0.4.1
Date: Mon, 31 Mar 2025 19:42:45 +0000
Message-ID: <394849.rc2021667243@nixpkgs.nixlore.dev>
In-Reply-To: <394849.rc2020951885@nixpkgs.nixlore.dev>
References: <394849@nixpkgs.nixlore.dev> <394849.rc2020951885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394849#discussion_r2021667243
X-GitHub-Login: Arbel-arad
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

i changed it, but seems like there is no difference in functionality from what i can tell.
is `finalAttrs` considered better than `rec`?
