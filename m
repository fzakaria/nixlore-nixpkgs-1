From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: init at v0.3.0
Date: Thu, 17 Apr 2025 23:02:20 +0000
Message-ID: <399316.rc2049739106@nixpkgs.nixlore.dev>
In-Reply-To: <399316.rc2049635783@nixpkgs.nixlore.dev>
References: <399316@nixpkgs.nixlore.dev> <399316.rc2049635783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399316#discussion_r2049739106
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrkflw/package.nix b/pkgs/by-name/wr/wrkflw/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    docker
> +  ];
> +
> +  # Tests require docker daemon running
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];

fixed
