From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 22 Jul 2025 11:46:50 +0000
Message-ID: <399266.rc2222271679@nixpkgs.nixlore.dev>
In-Reply-To: <399266.patch.4b81ba62e708@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.patch.4b81ba62e708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2222271679
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +      --add-flags "--"
> +  '';
> +
> +  meta = {
> +    badPlatforms = [
> +      # FileNotFoundError: [Errno 2] No such file or directory: 'xcodebuild'
> +      lib.systems.inspect.patterns.isDarwin
> +    ];

NIT: I would put it at the end, under `maintainers`.
