From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonar-scanner-cli: 4.7.0.2747 -> 6.2.1.4610
Date: Thu, 29 Aug 2024 23:10:42 +0000
Message-ID: <329764.rc1737449689@nixpkgs.nixlore.dev>
In-Reply-To: <329764.rc1730997115@nixpkgs.nixlore.dev>
References: <329764@nixpkgs.nixlore.dev> <329764.rc1730997115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329764#discussion_r1737449689
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    coreutils
> +    makeWrapper
> +    unzip
> +  ];
> +
> +  doCheck = false;
> +
> +  installPhase = ''

https://nix.dev/manual/nix/2.18/command-ref/conf-file.html#conf-sandbox

Looks like I misread, `sandbox` defaults to `true` only for Linux so my Darwin machine doesn't have it enabled.
