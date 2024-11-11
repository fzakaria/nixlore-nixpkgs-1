From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jpilot: init at 2.0.2
Date: Mon, 11 Nov 2024 20:45:55 +0000
Message-ID: <350040.rc1837175291@nixpkgs.nixlore.dev>
In-Reply-To: <350040.rc1835568617@nixpkgs.nixlore.dev>
References: <350040@nixpkgs.nixlore.dev> <350040.rc1835568617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350040#discussion_r1837175291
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

This repository is a fork that represents the most recent effort to make pilot-link compatible with modern systems. The version 0.12.3, which dates back to 2007, is known to be broken and originates from the original upstream. Since then, the project has branched into several forks, and there is no consistent versioning scheme among them. For instance, there is an AUR package that labels its patched version as "0.12.5," while an Ubuntu PPA from the author of Jpilot refers to theirs as "0.12.99." Given this lack of standardization, I believe it would be more appropriate to stick with calling it "unstable."
