From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netcap: init at 0.6.11
Date: Fri, 06 Jun 2025 19:40:12 +0000
Message-ID: <414553.rc2132815460@nixpkgs.nixlore.dev>
In-Reply-To: <414553.rc2132662521@nixpkgs.nixlore.dev>
References: <414553@nixpkgs.nixlore.dev> <414553.rc2132662521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414553#discussion_r2132815460
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcap/package.nix b/pkgs/by-name/ne/netcap/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +        # couldn't open packet socket: operation not permitted
> +        "TestCaptureLive"
> +        # requires local test data
> +        "TestCapturePCAP"
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +

`nix shell nixpkgs#ripgrep -c rg "versionCheckHook"`
