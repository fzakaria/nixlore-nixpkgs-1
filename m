From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 04 Jun 2025 16:48:23 +0000
Message-ID: <361571.rc2127036765@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.725597318e65@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.725597318e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2127036765
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole-web/package.nix b/pkgs/by-name/pi/pihole-web/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +    mkdir -p $out/share/doc/$name/
> +    cp README.md $out/share/doc/$name/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {

`homepage` and `changelog` missing
