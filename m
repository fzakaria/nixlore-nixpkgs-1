From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Wed, 05 Feb 2025 02:02:45 +0000
Message-ID: <375229.rc1942147363@nixpkgs.nixlore.dev>
In-Reply-To: <375229.rc1941822574@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev> <375229.rc1941822574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#discussion_r1942147363
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    )
> +    EOF
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    runHook postCheck
> +  '';

I believe those are the default
