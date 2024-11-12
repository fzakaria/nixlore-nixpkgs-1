From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jpilot: init at 2.0.2
Date: Tue, 12 Nov 2024 12:59:45 +0000
Message-ID: <350040.rc1838061478@nixpkgs.nixlore.dev>
In-Reply-To: <350040.rc1835568617@nixpkgs.nixlore.dev>
References: <350040@nixpkgs.nixlore.dev> <350040.rc1835568617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350040#discussion_r1838061478
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pilot-link/package.nix b/pkgs/by-name/pi/pilot-link/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  libpng,
> +  enableLibusb ? true,
> +  libusb-compat-0_1,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "pilot-link";
> +  version = "unstable-2022-09-26";

Then you need to at least add "0-" in front. (This is a relatively new requirement)
