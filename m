From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions.nix_2_26: init at 2.26.1
Date: Mon, 27 Jan 2025 13:25:02 +0000
Message-ID: <375856.rc1930524515@nixpkgs.nixlore.dev>
In-Reply-To: <375856.patch.ae7447170667@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev> <375856.patch.ae7447170667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856#discussion_r1930524515
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/2_26/dependencies.nix b/pkgs/tools/package-management/nix/2_26/dependencies.nix
> @@ -0,0 +1,201 @@
> [...]
> +      };
> +
> +  boehmgc = pkgs.boehmgc.override {
> +    enableLargeConfig = true;
> +  };
> +
> +  # TODO Hack until https://github.com/NixOS/nixpkgs/issues/45462 is fixed.
> +  boost =

Just a heads up. We didn't use to have this override in nixpkgs. Question is if we want this now?
