From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 12 Aug 2025 21:45:09 +0000
Message-ID: <399266.rc2271364239@nixpkgs.nixlore.dev>
In-Reply-To: <399266.rc2222274072@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.rc2222274072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2271364239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ov/overseerr/package.nix b/pkgs/by-name/ov/overseerr/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    makeWrapper "${lib.getExe nodejs}" "$out/bin/overseerr" \
> +      --set NODE_ENV production \
> +      --chdir "$out/lib/node_modules/overseerr" \
> +      --add-flags "dist/index.js" \
> +      --add-flags "--"
> +  '';
> +

Ok, thanks for checking!
