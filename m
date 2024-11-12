From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jpilot: init at 2.0.2
Date: Tue, 12 Nov 2024 13:15:26 +0000
Message-ID: <350040.rc1838083096@nixpkgs.nixlore.dev>
In-Reply-To: <350040.rc1835568617@nixpkgs.nixlore.dev>
References: <350040@nixpkgs.nixlore.dev> <350040.rc1835568617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350040#discussion_r1838083096
X-GitHub-Login: PapayaJackal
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

Thank you for the clarification! I've updated the version to "0.12.3-unstable-2022-09-26".
