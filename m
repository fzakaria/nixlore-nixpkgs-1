From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Tue, 07 Oct 2025 18:23:53 +0000
Message-ID: <416436.rc2411525574@nixpkgs.nixlore.dev>
In-Reply-To: <416436.patch.383d3ffaf338@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.patch.383d3ffaf338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2411525574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-core/package.nix b/pkgs/by-name/pl/plasticscm-client-core/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      e2fsprogs.out
> +      keyutils.lib
> +      numactl.out
> +    ]
> +    ++ extraLibs pkgs;
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/$pname $out/bin/cm

Please use the literal string instead of pname
