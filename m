From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmltoman: init at 0.6
Date: Mon, 03 Jun 2024 00:02:58 +0000
Message-ID: <305096.rc1623677816@nixpkgs.nixlore.dev>
In-Reply-To: <305096.rc1623661706@nixpkgs.nixlore.dev>
References: <305096@nixpkgs.nixlore.dev> <305096.rc1623661706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305096#discussion_r1623677816
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmltoman/package.nix b/pkgs/by-name/xm/xmltoman/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  dontBuild = true;
> +
> +  # File installation and setup similar to Makefile commands below.
> +
> +  installPhase = ''
> +    runHook preInstall

Ok understood. Thanks.
