From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpris-discord-rpc: init at 0.4.0
Date: Wed, 28 May 2025 02:38:02 +0000
Message-ID: <411588.rc2110762302@nixpkgs.nixlore.dev>
In-Reply-To: <411588.patch.59b7e9b9d1b1@nixpkgs.nixlore.dev>
References: <411588@nixpkgs.nixlore.dev> <411588.patch.59b7e9b9d1b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411588#discussion_r2110762302
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpris-discord-rpc/package.nix b/pkgs/by-name/mp/mpris-discord-rpc/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "mpris-discord-rpc";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "patryk-ku";
> +    repo = "mpris-discord-rpc";
> +    rev = "v${finalAttrs.version}";

suggestion, tag can be used inplace of rev for tags
