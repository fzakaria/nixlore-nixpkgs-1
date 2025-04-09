From: "aschleck" <aschleck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dalphaball: init at 0-unstable-2023-06-15
Date: Wed, 09 Apr 2025 23:37:16 +0000
Message-ID: <397514.rc2036278772@nixpkgs.nixlore.dev>
In-Reply-To: <397514.patch.1642cac9ec2d@nixpkgs.nixlore.dev>
References: <397514@nixpkgs.nixlore.dev> <397514.patch.1642cac9ec2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397514#discussion_r2036278772
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dalphaball/package.nix b/pkgs/by-name/da/dalphaball/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Computes the surface area and volume of unions of many balls";
> +    mainProgram = "DAlphaBall";
> +    homepage = "https://github.com/outpace-bio/DAlphaBall";
> +    license = licenses.lgpl2;
> +    maintainers = with maintainers; [ aschleck ];

Thank you for the quick review! Apologies for missing this step
