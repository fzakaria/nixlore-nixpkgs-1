From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sscep: init at 0.10.0
Date: Wed, 04 Sep 2024 06:23:42 +0000
Message-ID: <336812.rc1743137958@nixpkgs.nixlore.dev>
In-Reply-To: <336812.rc1741994338@nixpkgs.nixlore.dev>
References: <336812@nixpkgs.nixlore.dev> <336812.rc1741994338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336812#discussion_r1743137958
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sscep/package.nix b/pkgs/by-name/ss/sscep/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    libtool
> +    pkg-config
> +  ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = with lib; {
> +    description = "SSCEP is a client-only implementation of the SCEP (Cisco System's Simple Certificate Enrollment Protocol).";

Resolved with 38c9e6d45d83fa1d0ed81929f031a274f1dfd526
