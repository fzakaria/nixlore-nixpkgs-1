From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmltoman: init at 0.6
Date: Sun, 02 Jun 2024 23:42:34 +0000
Message-ID: <305096.rc1623674186@nixpkgs.nixlore.dev>
In-Reply-To: <305096.rc1623661706@nixpkgs.nixlore.dev>
References: <305096@nixpkgs.nixlore.dev> <305096.rc1623661706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305096#discussion_r1623674186
X-GitHub-Login: kirillrdy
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

it's just a common formatting pattern to leave a new line after `runHook preInstall`

and new line before `runHook postInstall`
