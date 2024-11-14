From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chirpstack-concentratord: init at 4.4.2
Date: Thu, 14 Nov 2024 02:51:12 +0000
Message-ID: <353921.rc1841491457@nixpkgs.nixlore.dev>
In-Reply-To: <353921.patch.194b5691c67d@nixpkgs.nixlore.dev>
References: <353921@nixpkgs.nixlore.dev> <353921.patch.194b5691c67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353921#discussion_r1841491457
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libloragw-sx1302/package.nix b/pkgs/by-name/li/libloragw-sx1302/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "libloragw-sx1302";
> +  version = "2.1.0r7";
> +
> +  src = fetchFromGitHub {
> +    owner = "brocaar";
> +    repo = "sx1302_hal";
> +    rev = "c3d99009556fdfe273c3a53306082ef181333c7a";

Also
