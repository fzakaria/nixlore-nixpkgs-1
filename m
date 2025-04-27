From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iota-desktop: init at 2.0.12
Date: Sun, 27 Apr 2025 03:58:38 +0000
Message-ID: <402073.rc2061992783@nixpkgs.nixlore.dev>
In-Reply-To: <402073.patch.7f09234dba82@nixpkgs.nixlore.dev>
References: <402073@nixpkgs.nixlore.dev> <402073.patch.7f09234dba82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402073#discussion_r2061992783
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iota-desktop/package.nix b/pkgs/by-name/fi/firefly-iota-desktop/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +}:
> +
> +let
> +  pname = "firefly-iota-desktop";
> +  version = "2.0.12";
> +  src = fetchurl {
> +    url = "https://github.com/iotaledger/firefly/releases/download/desktop-iota-${version}/firefly-iota-desktop-${version}.AppImage";
> +    sha256 = "sha256:57e45bac47195a66c7bab36199ed44b9f607b44097f77c17865809346d44e2d5";

instead use `hash = "sha256-...";` (an empty hash will give an error with the correct one)
