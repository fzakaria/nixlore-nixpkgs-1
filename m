From: "Rookeur" <Rookeur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olvid: init at 1.5.0
Date: Wed, 06 Mar 2024 18:44:54 +0000
Message-ID: <293350.rc1514983498@nixpkgs.nixlore.dev>
In-Reply-To: <293350.rc1512983909@nixpkgs.nixlore.dev>
References: <293350@nixpkgs.nixlore.dev> <293350.rc1512983909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293350#discussion_r1514983498
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    "--add-opens=java.desktop/sun.awt.geom=ALL-UNNAMED"
> +    "--add-opens=java.base/java.util=ALL-UNNAMED"
> +    "--add-opens=java.desktop/javax.swing=ALL-UNNAMED"
> +    "--add-opens=java.desktop/sun.awt.shell=ALL-UNNAMED"
> +  ];
> +in
> +
> +stdenv.mkDerivation rec {

Indeed it is way better than using rec thanks for the documentation very useful
