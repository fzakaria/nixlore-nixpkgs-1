From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-gmessages: init at 0.5.2
Date: Fri, 13 Dec 2024 05:58:25 +0000
Message-ID: <362958.rc1883342319@nixpkgs.nixlore.dev>
In-Reply-To: <362958.rc1882046399@nixpkgs.nixlore.dev>
References: <362958@nixpkgs.nixlore.dev> <362958.rc1882046399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362958#discussion_r1883342319
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-8KexkPsRqzlVeYMF0dVgDMS38zQ3i+erQgsdgHDOCF0=";
> +
> +  buildInputs = lib.optional (!withGoolm) olm;
> +  tags = lib.optional withGoolm "goolm";
> +
> +  doCheck = false;

Actually the unit tests of this package works correctly. I copied this line from `mautrix-whatsapp` and didn't test the unit test at all.
