From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 30 Mar 2025 16:26:38 +0000
Message-ID: <394621.rc2020195268@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2020183035@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2020183035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2020195268
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    mkdir -p $out
> +    cp -r .next $out/.next
> +    cp -r public $out/public
> +    cp package*.json $out/
> +    cp next.config.mjs $out/
> +    cp -r prisma $out/prisma
> +    cp -r node_modules $out/
> +  '';

I'm not to sure about the script I just added, but I guess next requires the working directory to contain the `.next` directory.
