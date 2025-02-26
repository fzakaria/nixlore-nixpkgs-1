From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: add u2f support
Date: Wed, 26 Feb 2025 17:09:42 +0000
Message-ID: <375966.rc1972002962@nixpkgs.nixlore.dev>
In-Reply-To: <375966.patch.ed66bce5a016@nixpkgs.nixlore.dev>
References: <375966@nixpkgs.nixlore.dev> <375966.patch.ed66bce5a016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375966#discussion_r1972002962
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libu2f-emu/package.nix b/pkgs/by-name/li/libu2f-emu/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libu2f-emu";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "eveldun";

Out of curiosity, why is this the appropriate fork?
