From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 02 Jun 2025 10:37:51 +0000
Message-ID: <361571.rc2120736368@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.0b0066777218@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.0b0066777218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2120736368
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
> @@ -0,0 +1,259 @@
> [...]
> +(resholve.mkDerivation rec {
> +  pname = "pihole";
> +  version = "6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "pi-hole";
> +    repo = "pi-hole";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
