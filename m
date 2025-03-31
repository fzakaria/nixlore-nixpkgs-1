From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptographic-id-rs: init at 0.4.1
Date: Mon, 31 Mar 2025 20:02:42 +0000
Message-ID: <394849.rc2021691226@nixpkgs.nixlore.dev>
In-Reply-To: <394849.rc2020951885@nixpkgs.nixlore.dev>
References: <394849@nixpkgs.nixlore.dev> <394849.rc2020951885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394849#discussion_r2021691226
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

> i changed it, but seems like there is no difference in functionality from what i can tell. is `finalAttrs` considered better than `rec`?

Yeah. Kinda. The jury is still kinda out on that one. Basically it allows you to remvoe the rec and makes overriding easier, but also slightly increases eval times so.
