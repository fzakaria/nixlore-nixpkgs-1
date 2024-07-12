From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisky: init at 2.3.2
Date: Fri, 12 Jul 2024 21:43:12 +0000
Message-ID: <326659.rc1676487287@nixpkgs.nixlore.dev>
In-Reply-To: <326659.patch.837312f307b9@nixpkgs.nixlore.dev>
References: <326659@nixpkgs.nixlore.dev> <326659.patch.837312f307b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326659#discussion_r1676487287
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisky/package.nix b/pkgs/by-name/wh/whisky/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      update-source-version whisky "$version" --file=./pkgs/by-name/wh/whisky/package.nix
> +    '';
> +  });
> +
> +  meta = {
> +    description = "Wine wrapper built with SwiftUI";
> +    homepage = "https://getwhisky.app/";
> +    license = lib.licenses.gpl3;

gpl3 is deprecated in favor of gpl3Only or gpl3Plus
