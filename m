From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sat, 13 Apr 2024 13:57:50 +0000
Message-ID: <302136.rc1564048369@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1557903740@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1557903740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1564048369
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +in
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "firefly-iii";
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://github.com/firefly-iii/firefly-iii/releases/download/v${version}/FireflyIII-v${version}.zip";

I've built it from source. There's a bit of file duplication, but I don't think it's too bad yet.
