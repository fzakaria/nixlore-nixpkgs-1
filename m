From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chirpstack-concentratord: init at 4.4.2
Date: Thu, 14 Nov 2024 02:51:06 +0000
Message-ID: <353921.rc1841491394@nixpkgs.nixlore.dev>
In-Reply-To: <353921.patch.d80e22380801@nixpkgs.nixlore.dev>
References: <353921@nixpkgs.nixlore.dev> <353921.patch.d80e22380801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353921#discussion_r1841491394
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloragw-sx1301/package.nix b/pkgs/by-name/li/libloragw-sx1301/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "libloragw-sx1301";
> +  version = "5.0.1r2";
> +
> +  src = fetchFromGitHub {
> +    owner = "brocaar";
> +    repo = "lora_gateway";
> +    rev = "59381129a07858a2a91aeffe21cd6a728219cf23";

Also
