From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Tue, 06 May 2025 06:32:50 +0000
Message-ID: <395656.rc2074810172@nixpkgs.nixlore.dev>
In-Reply-To: <395656.rc2026802475@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.rc2026802475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2074810172
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    Icon=better-control
> +    Categories=Utility;System;
> +    Terminal=false
> +    EOF
> +
> +    runHook postInstall
> +  '';
> +

Can you please add a comment, justifying why you disable the tests as I suggested?
