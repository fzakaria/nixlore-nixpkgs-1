From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Wed, 29 Jan 2025 21:38:07 +0000
Message-ID: <372510.rc1934681378@nixpkgs.nixlore.dev>
In-Reply-To: <372510.rc1933021238@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.rc1933021238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1934681378
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    syrupy
> +    pygithub
> +    versionCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];
> +
> +  disabledTestPaths =

Good catch, thanks ! With these, 4 tests are indeed skipped. Hopefully, it will make it pass on darwin.
