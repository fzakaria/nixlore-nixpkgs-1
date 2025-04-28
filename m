From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.spsdk: 2.5.0 -> 2.6.1
Date: Mon, 28 Apr 2025 16:51:00 +0000
Message-ID: <402515.rc2064089717@nixpkgs.nixlore.dev>
In-Reply-To: <402515.rc2064061182@nixpkgs.nixlore.dev>
References: <402515@nixpkgs.nixlore.dev> <402515.rc2064061182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402515#discussion_r2064089717
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk-mcu-link/default.nix b/pkgs/development/python-modules/spsdk-mcu-link/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +      doCheck = true;
> +    };
> +  };
> +
> +  meta = {
> +    description = "Debugger probe plugin for SPSDK supporting LPC-Link/MCU-Link from NXP";
> +    homepage = "https://pypi.org/project/spsdk-mcu-link";

I found it less informative. Also, we can't pin it to a specific test (as they don't exist).
