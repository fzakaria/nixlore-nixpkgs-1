From: "amyipdev" <amyipdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwalarmctl: init at 0.1.0
Date: Wed, 12 Jun 2024 05:09:17 +0000
Message-ID: <316279.rc1635822944@nixpkgs.nixlore.dev>
In-Reply-To: <316279.rc1623947848@nixpkgs.nixlore.dev>
References: <316279@nixpkgs.nixlore.dev> <316279.rc1623947848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316279#discussion_r1635822944
X-GitHub-Login: amyipdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwalarmctl/package.nix b/pkgs/by-name/pw/pwalarmctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "pwalarmd";
> +    rev = "v${version}";
> +    hash = "sha256-xoC1PtDQjkvoWb9x8A43ITo6xyYOv9hxH2pxiZBBvKI=";
> +  };
> +
> +  configurePhase = ''
> +    cargo check
> +  '';

So, does something need to be changed?
