From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: init at 0.2.0
Date: Sun, 10 Nov 2024 21:29:58 +0000
Message-ID: <354870.rc1835786161@nixpkgs.nixlore.dev>
In-Reply-To: <354870.rc1835721852@nixpkgs.nixlore.dev>
References: <354870@nixpkgs.nixlore.dev> <354870.rc1835721852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354870#discussion_r1835786161
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mergiraf/package.nix b/pkgs/by-name/me/mergiraf/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "mergiraf";
> +  version = "0.2.0";
> +
> +  src = fetchzip {
> +    urls = [ "https://codeberg.org/mergiraf/mergiraf/archive/v${version}.tar.gz" ];

good question. fixed
