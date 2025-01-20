From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certstream-server-go: init at 1.7.0
Date: Mon, 20 Jan 2025 13:45:49 +0000
Message-ID: <359739.rc1922429715@nixpkgs.nixlore.dev>
In-Reply-To: <359739.patch.30a7706904f7@nixpkgs.nixlore.dev>
References: <359739@nixpkgs.nixlore.dev> <359739.patch.30a7706904f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359739#discussion_r1922429715
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/certstream-server-go/package.nix b/pkgs/by-name/ce/certstream-server-go/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    hash = "sha256-iA4kwhGvAkRL0cMCfo0mdQYUZbWk3Y8xdb7jjjTaRFM=";
> +  };
> +
> +  vendorHash = "sha256-S5uF+i5Qsgi3M7B7LbO7CDO2GkWXn4X8wK/hgSSedHo=";
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };

`passthru` should be placed last, right before `meta`.
