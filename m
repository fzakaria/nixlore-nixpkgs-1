From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Sun, 10 Aug 2025 09:41:10 +0000
Message-ID: <399266.rc2265203863@nixpkgs.nixlore.dev>
In-Reply-To: <399266.rc2222271679@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.rc2222271679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2265203863
X-GitHub-Login: jf-uu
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

Is there a documented order for these? I've just kept them in alphabetical order :grin:
