From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: init at 1.2.0
Date: Sat, 21 Jun 2025 13:53:35 +0000
Message-ID: <414976.rc2160043948@nixpkgs.nixlore.dev>
In-Reply-To: <414976.rc2160013262@nixpkgs.nixlore.dev>
References: <414976@nixpkgs.nixlore.dev> <414976.rc2160013262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414976#discussion_r2160043948
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    cp -r .next/static $out/.next/static
> +    cp -r dist $out/dist
> +    cp -r init $out/dist/init
> +
> +    cp server/db/names.json $out/dist/names.json
> +    cp -r public $out/public
> +    cp -r node_modules $out/

I've seen the message on Matrix. All good! TIL :)
